//
//  RequestLogger.swift
//  Network
//
//  Created by 최수훈 on 12/20/26.
//

import AppFoundation
import Foundation
import Pulse

/// 보내는 요청을 디버그 콘솔에 그대로 남기고, Pulse 의 Request Body 에서 multipart 내용이 보이게 한다. DEBUG 빌드에서만 동작한다.
/// multipart 본문은 파트별로 나눠 JSON·텍스트 파트는 내용을, 파일 파트는 크기만 적는다.
/// 콘솔에서 가리는 것은 Authorization 헤더 값뿐이다 (앞부분만 남김). 본문의 로그인 idToken, FCM-TOKEN 헤더 등은 그대로 찍힌다.
public enum RequestLogger {
  static func log(_ request: URLRequest) {
    #if DEBUG
    Log.raw("========== [REQUEST] ==========")
    Log.raw("\(request.httpMethod ?? "GET") \(request.url?.absoluteString ?? "unknown")")
    describe(request).forEach { Log.raw($0) }
    Log.raw("===============================")
    #endif
  }

  /// Pulse 의 Request Body 는 글자로 읽히지 않는 본문을 크기로만 보여 준다. multipart 는 파일 파트 때문에 늘 그렇게 되므로,
  /// Pulse 가 기록하기 직전에 multipart 본문을 파트별 글자(파일 파트는 크기만)로 바꿔 둔다.
  /// 그래서 Pulse 의 Request Body 크기는 바꾼 글자 기준이고 파일 원본은 Pulse 에 남지 않는다. 실제로 보낸 크기는 Content-Length 헤더에 있다.
  /// 앱 시작 때 Pulse 로깅을 켜기 전에 한 번 부른다.
  public static func formatPulseRequestBodies() {
    #if DEBUG
    NetworkLogger.shared = NetworkLogger { configuration in
      configuration.willHandleEvent = { event in readableForPulse(event) }
    }
    #endif
  }
}

extension RequestLogger {
  fileprivate static func readableForPulse(_ event: LoggerStore.Event) -> LoggerStore.Event? {
    guard case .networkTaskCompleted(var task) = event,
          let body = task.requestBody,
          let contentType = task.originalRequest.headers?
            .first(where: { $0.key.caseInsensitiveCompare("Content-Type") == .orderedSame })?.value,
          let boundary = boundary(in: contentType)
    else { return event }

    let lines = ["(Pulse 표시용: 파일 파트는 크기만 남김. 실제로 보낸 본문 \(body.count) bytes)"]
      + multipartLines(body, boundary: boundary)
    task.requestBody = Data(lines.joined(separator: "\n").utf8)
    return .networkTaskCompleted(task)
  }

  /// 헤더와 본문을 한 줄씩
  fileprivate static func describe(_ request: URLRequest) -> [String] {
    var lines: [String] = []
    let headers = request.allHTTPHeaderFields ?? [:]
    for key in headers.keys.sorted(by: { $0.lowercased() < $1.lowercased() }) {
      let value = headers[key] ?? ""
      let shown = key.caseInsensitiveCompare("Authorization") == .orderedSame ? masked(value) : value
      lines.append("• \(key): \(shown)")
    }

    guard let body = request.httpBody, !body.isEmpty else { return lines }
    lines.append("BODY (\(body.count) bytes)")
    let contentType = request.value(forHTTPHeaderField: "Content-Type") ?? ""
    if let boundary = boundary(in: contentType) {
      lines += multipartLines(body, boundary: boundary)
    } else {
      lines += contentLines(body)
    }
    return lines
  }

  fileprivate static func masked(_ value: String) -> String {
    guard value.count > 16 else { return "(가림)" }
    return "\(value.prefix(16))…(가림, 총 \(value.count)자)"
  }

  /// `multipart/form-data; boundary=XXX` 의 XXX
  fileprivate static func boundary(in contentType: String) -> String? {
    guard contentType.lowercased().hasPrefix("multipart/") else { return nil }
    return contentType
      .components(separatedBy: ";")
      .map { $0.trimmingCharacters(in: .whitespaces) }
      .first { $0.lowercased().hasPrefix("boundary=") }
      .map { String($0.dropFirst("boundary=".count)).trimmingCharacters(in: CharacterSet(charactersIn: "\"")) }
  }

  /// `--boundary` 사이를 파트로 자른다. 마지막 `--boundary--` 뒤는 버린다.
  fileprivate static func multipartLines(_ body: Data, boundary: String) -> [String] {
    let delimiter = Data("--\(boundary)".utf8)
    var lines: [String] = []
    var partStart: Data.Index?
    var searchFrom = body.startIndex
    while let found = body.range(of: delimiter, in: searchFrom..<body.endIndex) {
      if let start = partStart {
        lines += partLines(body[start..<found.lowerBound])
      }
      partStart = found.upperBound
      searchFrom = found.upperBound
    }
    return lines
  }

  /// 파트 하나: CRLF, 파트 헤더들, 빈 줄, 내용, CRLF
  fileprivate static func partLines(_ rawPart: Data) -> [String] {
    let crlf = Data("\r\n".utf8)
    var part = rawPart
    if part.starts(with: crlf) { part = part.dropFirst(crlf.count) }
    if part.suffix(crlf.count) == crlf { part = part.dropLast(crlf.count) }
    guard let headerEnd = part.range(of: Data("\r\n\r\n".utf8)) else { return [] }

    let headerLines = String(decoding: part[part.startIndex..<headerEnd.lowerBound], as: UTF8.self)
      .components(separatedBy: "\r\n")
    let content = Data(part[headerEnd.upperBound...])
    let contentType = headerLines
      .first { $0.lowercased().hasPrefix("content-type:") }
      .map { String($0.dropFirst("content-type:".count)).trimmingCharacters(in: .whitespaces) } ?? ""

    var lines = headerLines.map { "  \($0)" }
    if isText(contentType) {
      lines += contentLines(content, indent: "  ")
    } else {
      lines.append("  <파일 \(content.count) bytes>")
    }
    return lines
  }

  fileprivate static func isText(_ contentType: String) -> Bool {
    let type = contentType.lowercased()
    return type.isEmpty || type.contains("json") || type.hasPrefix("text/")
  }

  /// JSON 이면 줄을 맞춰서, 아니면 UTF-8 글자로. 글자가 아니면 크기만.
  fileprivate static func contentLines(_ data: Data, indent: String = "") -> [String] {
    let text: String
    if let object = try? JSONSerialization.jsonObject(with: data),
       let pretty = try? JSONSerialization.data(
         withJSONObject: object,
         options: [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]
       ) {
      text = String(decoding: pretty, as: UTF8.self)
    } else if let string = String(data: data, encoding: .utf8) {
      text = string
    } else {
      return ["\(indent)<바이너리 \(data.count) bytes>"]
    }
    return text.components(separatedBy: "\n").map { "\(indent)\($0)" }
  }
}

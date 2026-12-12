//
//  MultipartFormData.swift
//  Networking
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

/// multipart/form-data 본문 빌더. BaseAPI 의 `bodyData` 와 `contentType` 헤더에 함께 쓴다.
public struct MultipartFormData {
  public let boundary: String
  private var body = Data()
  
  public var contentType: String {
    "multipart/form-data; boundary=\(boundary)"
  }
  
  public init(boundary: String = "Boundary-\(UUID().uuidString)") {
    self.boundary = boundary
  }
  
  /// 서버가 `@RequestPart` 로 받는 JSON 객체 파트. 파트 Content-Type 이 application/json 이어야 한다.
  public mutating func appendJSON(name: String, object: [String: Any]) throws {
    let data = try JSONSerialization.data(withJSONObject: object)
    appendPart(
      disposition: "form-data; name=\"\(name)\"",
      contentType: "application/json",
      data: data
    )
  }
  
  public mutating func appendFile(name: String, fileName: String, mimeType: String, data: Data) {
    appendPart(
      disposition: "form-data; name=\"\(name)\"; filename=\"\(fileName)\"",
      contentType: mimeType,
      data: data
    )
  }
  
  /// 닫는 boundary 를 붙인 최종 본문
  public func finalized() -> Data {
    var result = body
    result.append(Data("--\(boundary)--\r\n".utf8))
    return result
  }
  
  private mutating func appendPart(disposition: String, contentType: String, data: Data) {
    body.append(Data("--\(boundary)\r\n".utf8))
    body.append(Data("Content-Disposition: \(disposition)\r\n".utf8))
    body.append(Data("Content-Type: \(contentType)\r\n\r\n".utf8))
    body.append(data)
    body.append(Data("\r\n".utf8))
  }
}

//
//  CrewDateFormat.swift
//  Infrastructure
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

/// 임장크루 API 날짜 형식. 서버는 타임존 없는 KST 로 주고받는다.
enum CrewDateFormat {
  private static let kst = TimeZone(identifier: "Asia/Seoul") ?? .current
  
  private static func formatter(_ format: String) -> DateFormatter {
    let formatter = DateFormatter()
    formatter.locale = Locale(identifier: "en_US_POSIX")
    formatter.timeZone = kst
    formatter.dateFormat = format
    return formatter
  }
  
  /// 요청 바디: scheduleDate
  static let date = formatter("yyyy-MM-dd")
  /// 요청 바디: startTime · endTime
  static let time = formatter("HH:mm")
  /// 요청 바디: recruitEndAt
  static let dateTimeMinute = formatter("yyyy-MM-dd HH:mm")
  
  private static let responseFormatters = [
    formatter("yyyy-MM-dd'T'HH:mm:ss.SSSSSS"),
    formatter("yyyy-MM-dd'T'HH:mm:ss.SSS"),
    formatter("yyyy-MM-dd'T'HH:mm:ss"),
    formatter("yyyy-MM-dd'T'HH:mm"),
    // 대상 물건 카드의 매각기일 (홈 매물 목록과 같은 형식)
    formatter("yyyy-MM-dd HH:mm:ss")
  ]
  
  /// 응답 Date (예: 2026-10-25). 그날 0시(한국 시간)로 읽는다. 해석 못 하면 nil.
  static func parseDate(_ string: String?) -> Date? {
    guard let string, !string.isEmpty else { return nil }
    return date.date(from: string)
  }
  
  /// 응답 DateTime (예: 2026-10-18T23:00:00). 해석 못 하면 nil.
  static func parseDateTime(_ string: String?) -> Date? {
    guard let string, !string.isEmpty else { return nil }
    return responseFormatters.lazy.compactMap { $0.date(from: string) }.first
  }
}

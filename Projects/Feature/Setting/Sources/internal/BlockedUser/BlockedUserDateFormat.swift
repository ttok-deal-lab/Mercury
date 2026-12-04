//
//  BlockedUserDateFormat.swift
//  Setting
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 차단한 날짜 표기. 임장크루 표기 규칙의 '날짜(목록)' 중 날짜만: MM.DD(요일). 예) 10.19(월)
enum BlockedUserDateFormat {
  private static let formatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.calendar = Calendar(identifier: .gregorian)
    formatter.locale = Locale(identifier: Locale.preferredLanguages.first ?? "ko_KR")
    formatter.timeZone = TimeZone(identifier: "Asia/Seoul")
    formatter.dateFormat = "MM.dd(E)"
    return formatter
  }()

  static func shortDate(_ date: Date) -> String {
    formatter.string(from: date)
  }
}

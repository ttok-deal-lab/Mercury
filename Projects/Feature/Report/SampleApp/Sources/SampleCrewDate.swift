//
//  SampleCrewDate.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 와이어프레임과 같은 날짜를 만드는 샘플 도우미 (한국 시각)
enum SampleCrewDate {
  private static let formatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.locale = Locale(identifier: "en_US_POSIX")
    formatter.timeZone = TimeZone(identifier: "Asia/Seoul")
    formatter.dateFormat = "yyyy-MM-dd HH:mm"
    return formatter
  }()

  /// 예) kst("2026-10-17 15:00")
  static func kst(_ text: String) -> Date {
    formatter.date(from: text) ?? Date()
  }

  /// 지금에서 minutes 분 전
  static func minutesAgo(_ minutes: Int) -> Date {
    Date().addingTimeInterval(TimeInterval(-minutes * 60))
  }
}

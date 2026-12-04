//
//  ReportCrewDateRange.swift
//  Report
//
//  Created by 최수훈 on 10/25/26.
//

import Foundation

import UIComponent

/// 임장일 필터 기간. 시작 · 끝 모두 그날 0시.
struct ReportCrewDateRange: Equatable {
  let start: Date
  let end: Date

  private static let chipFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateFormat = "M.d"
    return formatter
  }()

  /// 필터 칩 이름. 예) 10.24, 기간이면 10.24~10.31 (물결표는 붙여 쓴다)
  func title(calendar: Calendar) -> String {
    let start = Self.chipFormatter.string(from: start)
    guard !calendar.isDate(self.start, inSameDayAs: end) else { return start }
    return L10n.crewFormatRange(start, Self.chipFormatter.string(from: end))
  }
}

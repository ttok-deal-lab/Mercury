//
//  ReportCrewDateQuickType.swift
//  Report
//
//  Created by 최수훈 on 10/25/26.
//

import Foundation

import UIComponent

/// 임장일 시트 빠른 선택. 한 주는 일요일 ~ 토요일이고, 이미 지난 날은 뺀다.
enum ReportCrewDateQuickType: CaseIterable {
  case thisWeek
  case thisWeekend
  case nextWeek

  var title: String {
    switch self {
    case .thisWeek: L10n.reportCrewListThisWeek
    case .thisWeekend: L10n.reportCrewListThisWeekend
    case .nextWeek: L10n.reportCrewListNextWeek
    }
  }

  func range(today: Date, calendar: Calendar) -> ReportCrewDateRange? {
    let today = calendar.startOfDay(for: today)
    let weekday = calendar.component(.weekday, from: today)
    guard let sunday = calendar.date(byAdding: .day, value: 1 - weekday, to: today),
          let saturday = calendar.date(byAdding: .day, value: 6, to: sunday) else { return nil }
    switch self {
    case .thisWeek:
      return ReportCrewDateRange(start: today, end: saturday)
    case .thisWeekend:
      // 일요일이면 이번 주말은 오늘 하루만 남는다.
      guard weekday != 1 else { return ReportCrewDateRange(start: today, end: today) }
      guard let nextSunday = calendar.date(byAdding: .day, value: 1, to: saturday) else { return nil }
      return ReportCrewDateRange(start: saturday, end: nextSunday)
    case .nextWeek:
      guard let nextSunday = calendar.date(byAdding: .day, value: 7, to: sunday),
            let nextSaturday = calendar.date(byAdding: .day, value: 6, to: nextSunday) else { return nil }
      return ReportCrewDateRange(start: nextSunday, end: nextSaturday)
    }
  }
}

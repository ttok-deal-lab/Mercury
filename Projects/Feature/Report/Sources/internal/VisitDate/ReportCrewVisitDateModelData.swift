//
//  ReportCrewVisitDateModelData.swift
//  Report
//
//  Created by 최수훈 on 10/25/26.
//

import Foundation

/// 임장일 필터 시트의 기간 선택. 첫 탭은 시작일, 다음 탭은 끝일, 그다음 탭은 새로 시작한다.
@Observable
final class ReportCrewVisitDateModelData {
  // MARK: - internal property
  /// 달력에 보이는 달의 1일
  var displayedMonth: Date
  var start: Date?
  var end: Date?

  let calendar: Calendar

  var selectedRange: ReportCrewDateRange? {
    guard let start else { return nil }
    return ReportCrewDateRange(start: start, end: end ?? start)
  }

  var monthTitle: String {
    Self.monthFormatter.string(from: displayedMonth)
  }

  /// 달력 칸: 첫 주 앞쪽 빈칸은 nil
  var dayCells: [Date?] {
    guard let range = calendar.range(of: .day, in: .month, for: displayedMonth) else { return [] }
    let firstWeekday = calendar.component(.weekday, from: displayedMonth)
    let leading = (firstWeekday - calendar.firstWeekday + 7) % 7
    let days: [Date?] = range.compactMap { day in
      calendar.date(byAdding: .day, value: day - 1, to: displayedMonth)
    }
    return Array(repeating: nil, count: leading) + days
  }

  /// 요일 헤더 (일 월 화 …)
  var weekdaySymbols: [String] {
    let symbols = Self.monthFormatter.veryShortWeekdaySymbols ?? []
    let start = calendar.firstWeekday - 1
    return Array(symbols[start...] + symbols[..<start])
  }

  /// 이번 달보다 앞으로는 못 간다 (지난 날짜는 고를 수 없음)
  var canMoveToPreviousMonth: Bool {
    displayedMonth > monthStart(of: Date())
  }

  // MARK: - private property
  private static let monthFormatter: DateFormatter = {
    let formatter = DateFormatter()
    // 요일 머리글이 화면 문자열과 같은 언어로 나오게 한다.
    formatter.locale = CrewFormat.locale
    formatter.dateFormat = "yyyy.MM"
    return formatter
  }()

  // MARK: - life cycle
  init(initialRange: ReportCrewDateRange?, calendar: Calendar) {
    self.calendar = calendar
    self.start = initialRange?.start
    self.end = initialRange?.end
    let base = initialRange?.start ?? Date()
    self.displayedMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: base)) ?? base
  }

  // MARK: - internal method
  func moveMonth(by value: Int) {
    guard let moved = calendar.date(byAdding: .month, value: value, to: displayedMonth) else { return }
    displayedMonth = moved
  }

  func isPast(_ day: Date) -> Bool {
    day < calendar.startOfDay(for: Date())
  }

  func isToday(_ day: Date) -> Bool {
    calendar.isDateInToday(day)
  }

  /// 시작 · 끝 (원으로 채우는 날)
  func isEdge(_ day: Date) -> Bool {
    [start, end].compactMap { $0 }.contains { calendar.isDate($0, inSameDayAs: day) }
  }

  /// 시작과 끝 사이 (띠로 잇는 날)
  func isBetween(_ day: Date) -> Bool {
    guard let start, let end else { return false }
    return day > start && day < end
  }

  func isRangeStart(_ day: Date) -> Bool {
    guard let start, let end, !calendar.isDate(start, inSameDayAs: end) else { return false }
    return calendar.isDate(day, inSameDayAs: start)
  }

  func isRangeEnd(_ day: Date) -> Bool {
    guard let start, let end, !calendar.isDate(start, inSameDayAs: end) else { return false }
    return calendar.isDate(day, inSameDayAs: end)
  }

  func select(_ day: Date) {
    guard !isPast(day) else { return }
    if let start, end == nil, day >= start {
      end = day
    } else {
      start = day
      end = nil
    }
  }

  func isQuickSelected(_ type: ReportCrewDateQuickType) -> Bool {
    guard let range = type.range(today: Date(), calendar: calendar) else { return false }
    return selectedRange == range && end != nil
  }

  func selectQuick(_ type: ReportCrewDateQuickType) {
    guard let range = type.range(today: Date(), calendar: calendar) else { return }
    start = range.start
    end = range.end
    displayedMonth = monthStart(of: range.start)
  }

  func reset() {
    start = nil
    end = nil
    displayedMonth = monthStart(of: Date())
  }

  // MARK: - private method

  private func monthStart(of date: Date) -> Date {
    calendar.date(from: calendar.dateComponents([.year, .month], from: date)) ?? date
  }
}

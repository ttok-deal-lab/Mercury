//
//  VisitDateModelData.swift
//  Report
//
//  Created by 최수훈 on 10/10/26.
//

import Foundation

@Observable
final class VisitDateModelData {
  // MARK: - internal property
  /// 달력에 보이는 달의 1일
  var displayedMonth: Date
  var selectedDay: Date?
  var hour: Int?
  var minute: Int?
  var endHour: Int?
  var endMinute: Int?
  
  let calendar: Calendar
  let hours: [Int] = Array(0...23)
  let minutes: [Int] = stride(from: 0, to: 60, by: 10).map { $0 }
  
  /// 종료 시간이 시작 시간보다 늦어야 고를 수 있다 (서버: endTime 은 시작 이후).
  var isSelectable: Bool {
    guard let selectedDate, let selectedEndDate else { return false }
    return selectedEndDate > selectedDate
  }
  
  /// 날짜 + 시작 시간
  var selectedDate: Date? {
    guard let selectedDay, let hour, let minute else { return nil }
    return calendar.date(bySettingHour: hour, minute: minute, second: 0, of: selectedDay)
  }
  
  /// 날짜 + 종료 시간 (임장은 하루 안에 끝난다)
  var selectedEndDate: Date? {
    guard let selectedDay, let endHour, let endMinute else { return nil }
    return calendar.date(bySettingHour: endHour, minute: endMinute, second: 0, of: selectedDay)
  }
  
  /// 하단 요약. 예) 23.10.21(월)
  var selectedDayText: String? {
    selectedDay.map { Self.summaryFormatter.string(from: $0) }
  }
  
  /// 하단 요약 시간. 예) 14:30~16:00
  var selectedTimeText: String? {
    guard let hour, let minute, let endHour, let endMinute else { return nil }
    return String(format: "%02d:%02d~%02d:%02d", hour, minute, endHour, endMinute)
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
  
  // MARK: - private property
  private static let summaryFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateFormat = "yy.MM.dd(E)"
    return formatter
  }()
  
  private static let monthFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateFormat = "yyyy.MM"
    return formatter
  }()
  
  // MARK: - life cycle
  init(initialDate: Date?, initialEndDate: Date?, calendar: Calendar = .current) {
    self.calendar = calendar
    let base = initialDate ?? Date()
    self.displayedMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: base)) ?? base
    if let initialDate {
      self.selectedDay = calendar.startOfDay(for: initialDate)
      self.hour = calendar.component(.hour, from: initialDate)
      self.minute = calendar.component(.minute, from: initialDate) / 10 * 10
    }
    if let initialEndDate {
      self.endHour = calendar.component(.hour, from: initialEndDate)
      self.endMinute = calendar.component(.minute, from: initialEndDate) / 10 * 10
    }
  }
  
  // MARK: - internal method
  func moveMonth(by value: Int) {
    guard let moved = calendar.date(byAdding: .month, value: value, to: displayedMonth) else { return }
    displayedMonth = moved
  }
  
  /// 이번 달보다 앞으로는 못 간다 (지난 날짜는 고를 수 없음)
  var canMoveToPreviousMonth: Bool {
    let thisMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: Date())) ?? Date()
    return displayedMonth > thisMonth
  }
  
  func isPast(_ day: Date) -> Bool {
    day < calendar.startOfDay(for: Date())
  }
  
  func isToday(_ day: Date) -> Bool {
    calendar.isDateInToday(day)
  }
  
  func isSelected(_ day: Date) -> Bool {
    guard let selectedDay else { return false }
    return calendar.isDate(day, inSameDayAs: selectedDay)
  }
  
  /// 1 = 일요일, 7 = 토요일
  func weekday(of day: Date) -> Int {
    calendar.component(.weekday, from: day)
  }
  
  func select(_ day: Date) {
    guard !isPast(day) else { return }
    selectedDay = day
  }
}

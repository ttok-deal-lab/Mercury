//
//  CrewScheduleRepositoriable.swift
//  Domain
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

public protocol CrewScheduleRepositoriable {
  /// 크루 검색 (공개 크루)
  func searchSchedules(condition: CrewScheduleSearchCondition, cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewSchedule>
  /// 내 참가 신청
  func fetchMyMatches(cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewMatch>
  func fetchSchedule(id: Int) async throws -> CrewSchedule
  func countSchedules(condition: CrewScheduleSearchCondition) async throws -> Int
  func fetchSuggestions(keyword: String, size: Int) async throws -> CrewSearchSuggestions
  func fetchSchedules(salesId: Int) async throws -> [CrewSchedule]
  func setOpenAlarm(scheduleId: Int, isOn: Bool) async throws -> Bool
}

//
//  CrewScheduleRepositoriable.swift
//  Domain
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

public protocol CrewScheduleRepositoriable {
  /// 크루 만들기. DRAFT 상태로 생성된다.
  func createSchedule(_ request: CrewScheduleCreateRequest) async throws -> CrewSchedule
  /// 임장 물건 지정 (DRAFT 만)
  func updateProperties(scheduleId: Int, propertyIds: [Int]) async throws -> CrewSchedule
  /// 모집 시작 (DRAFT → RECRUITING)
  func publish(scheduleId: Int) async throws -> CrewSchedule
  /// 크루 검색 (공개 크루)
  func searchSchedules(condition: CrewScheduleSearchCondition, cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewSchedule>
  /// 크루장 본인이 만든 크루
  func fetchMySchedules(cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewSchedule>
  /// 내 참가 신청
  func fetchMyMatches(cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewMatch>
  func fetchSchedule(id: Int) async throws -> CrewSchedule
  func countSchedules(condition: CrewScheduleSearchCondition) async throws -> Int
  func fetchSuggestions(keyword: String, size: Int) async throws -> CrewSearchSuggestions
  func fetchSchedules(salesId: Int) async throws -> [CrewSchedule]
  func setOpenAlarm(scheduleId: Int, isOn: Bool) async throws -> Bool
}

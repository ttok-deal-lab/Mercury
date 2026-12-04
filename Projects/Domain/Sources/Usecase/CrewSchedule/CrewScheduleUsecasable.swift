//
//  CrewScheduleUsecasable.swift
//  Domain
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

public protocol CrewScheduleUsecasable {
  func createSchedule(_ request: CrewScheduleCreateRequest) async throws -> CrewSchedule
  func updateProperties(scheduleId: Int, propertyIds: [Int]) async throws -> CrewSchedule
  func publish(scheduleId: Int) async throws -> CrewSchedule
  func searchSchedules(condition: CrewScheduleSearchCondition, cursor: Int?) async throws -> CrewCursorPage<CrewSchedule>
  func fetchMySchedules(cursor: Int?) async throws -> CrewCursorPage<CrewSchedule>
  func fetchMyMatches(cursor: Int?) async throws -> CrewCursorPage<CrewMatch>
  /// 내가 참가한(취소 제외) 크루. 참가 목록 한 페이지를 크루 상세로 바꿔 돌려준다.
  func fetchJoinedSchedules(cursor: Int?) async throws -> CrewCursorPage<CrewSchedule>
  func fetchSchedule(id: Int) async throws -> CrewSchedule
  /// 조건에 맞는 크루 수 (필터 시트의 'n개 크루 보기')
  func countSchedules(condition: CrewScheduleSearchCondition) async throws -> Int
  /// 검색 자동완성. 검색어가 비어 있으면 빈 결과
  func fetchSuggestions(keyword: String) async throws -> CrewSearchSuggestions
  /// 물건이 대상에 포함된 크루 (모집 중, 성사)
  func fetchSchedules(salesId: Int) async throws -> [CrewSchedule]
  /// 모집예정 크루의 오픈 알림 신청, 취소. 바뀐 신청 여부를 돌려준다.
  func setOpenAlarm(scheduleId: Int, isOn: Bool) async throws -> Bool
}

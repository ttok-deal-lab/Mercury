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
}

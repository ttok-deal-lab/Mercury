//
//  CrewOperationRepositoriable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public protocol CrewOperationRepositoriable {
  func prefill(propertyIds: [Int]) async throws -> CrewSchedulePrefill
  func createSchedule(_ draft: CrewScheduleDraft) async throws -> CrewSchedule
  func updateSchedule(scheduleId: Int, draft: CrewScheduleDraft, scope: CrewScheduleEditScopeType) async throws -> CrewSchedule
  func setProperties(scheduleId: Int, propertyIds: [Int]) async throws -> CrewSchedule
  func publish(scheduleId: Int) async throws -> CrewSchedule
  func deleteSchedule(scheduleId: Int) async throws
  func cancelSchedule(scheduleId: Int, reason: String?) async throws
  func completeSchedule(scheduleId: Int) async throws
  func fetchMySchedules(tab: CrewLeaderScheduleTabType?, cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewSchedule>
  func fetchSummary() async throws -> CrewLeaderScheduleSummary
  func fetchCrewMembers(scheduleId: Int, filter: CrewLeaderMatchFilterType?) async throws -> CrewLeaderScheduleMatches
}

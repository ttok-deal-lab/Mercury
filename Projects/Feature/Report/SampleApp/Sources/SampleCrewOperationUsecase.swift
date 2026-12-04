//
//  SampleCrewOperationUsecase.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 샘플앱용 CrewOperationUsecasable. 화면을 만드는 story 에서 필요한 응답을 채운다.
final class SampleCrewOperationUsecase: CrewOperationUsecasable, @unchecked Sendable {
  static let shared = SampleCrewOperationUsecase()

  func prefill(propertyIds: [Int]) async throws -> CrewSchedulePrefill {
    throw SampleUnavailableError(function: "prefill")
  }

  func createSchedule(_ draft: CrewScheduleDraft) async throws -> CrewSchedule {
    throw SampleUnavailableError(function: "createSchedule")
  }

  func updateSchedule(scheduleId: Int, draft: CrewScheduleDraft, scope: CrewScheduleEditScopeType) async throws -> CrewSchedule {
    throw SampleUnavailableError(function: "updateSchedule")
  }

  func setProperties(scheduleId: Int, propertyIds: [Int]) async throws -> CrewSchedule {
    throw SampleUnavailableError(function: "setProperties")
  }

  func publish(scheduleId: Int) async throws -> CrewSchedule {
    throw SampleUnavailableError(function: "publish")
  }

  func deleteSchedule(scheduleId: Int) async throws {
    throw SampleUnavailableError(function: "deleteSchedule")
  }

  func cancelSchedule(scheduleId: Int, reason: String?) async throws {
    throw SampleUnavailableError(function: "cancelSchedule")
  }

  func completeSchedule(scheduleId: Int) async throws {
    throw SampleUnavailableError(function: "completeSchedule")
  }

  func fetchMySchedules(tab: CrewLeaderScheduleTabType?, cursor: Int?) async throws -> CrewCursorPage<CrewSchedule> {
    throw SampleUnavailableError(function: "fetchMySchedules")
  }

  func fetchSummary() async throws -> CrewLeaderScheduleSummary {
    throw SampleUnavailableError(function: "fetchSummary")
  }

  func fetchCrewMembers(scheduleId: Int, filter: CrewLeaderMatchFilterType?) async throws -> CrewLeaderScheduleMatches {
    throw SampleUnavailableError(function: "fetchCrewMembers")
  }
}

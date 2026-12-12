//
//  SampleCrewOperationUsecase.swift
//  MyPageSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 설정 탭은 크루장 센터 요약의 운영 중 건수만 쓴다.
struct SampleCrewOperationUsecase: CrewOperationUsecasable {
  var operatingCount = 3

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
    CrewLeaderScheduleSummary(
      tabCounts: [:],
      statusCounts: [:],
      operatingCount: operatingCount,
      closingSoon: nil
    )
  }

  func fetchCrewMembers(scheduleId: Int, filter: CrewLeaderMatchFilterType?) async throws -> CrewLeaderScheduleMatches {
    throw SampleUnavailableError(function: "fetchCrewMembers")
  }
}

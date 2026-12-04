//
//  CrewOperationUsecase.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation

public final class CrewOperationUsecase: CrewOperationUsecasable {

  /// 스펙 기본값과 같은 페이지 크기
  private let pageSize = 10
  private let maxPropertyCount = 10
  private let maxTargetNoteLength = 300
  private let maxLeaderIntroLength = 2_000
  private let repository: CrewOperationRepositoriable

  public init(repository: CrewOperationRepositoriable) {
    self.repository = repository
  }

  public func prefill(propertyIds: [Int]) async throws -> CrewSchedulePrefill {
    guard (1...maxPropertyCount).contains(propertyIds.count), Set(propertyIds).count == propertyIds.count else {
      throw MercuryError(.crewInvalidRequest)
    }
    return try await repository.prefill(propertyIds: propertyIds)
  }

  public func createSchedule(_ draft: CrewScheduleDraft) async throws -> CrewSchedule {
    try validate(draft)
    try validate(propertyIds: draft.propertyIds)
    return try await repository.createSchedule(draft)
  }

  public func updateSchedule(
    scheduleId: Int,
    draft: CrewScheduleDraft,
    scope: CrewScheduleEditScopeType
  ) async throws -> CrewSchedule {
    try validate(draft)
    return try await repository.updateSchedule(scheduleId: scheduleId, draft: draft, scope: scope)
  }

  public func setProperties(scheduleId: Int, propertyIds: [Int]) async throws -> CrewSchedule {
    try validate(propertyIds: propertyIds)
    return try await repository.setProperties(scheduleId: scheduleId, propertyIds: propertyIds)
  }

  public func publish(scheduleId: Int) async throws -> CrewSchedule {
    try await repository.publish(scheduleId: scheduleId)
  }

  public func deleteSchedule(scheduleId: Int) async throws {
    try await repository.deleteSchedule(scheduleId: scheduleId)
  }

  public func cancelSchedule(scheduleId: Int, reason: String?) async throws {
    let trimmed = reason?.trimmingCharacters(in: .whitespacesAndNewlines)
    try await repository.cancelSchedule(scheduleId: scheduleId, reason: trimmed?.isEmpty == false ? trimmed : nil)
  }

  public func completeSchedule(scheduleId: Int) async throws {
    try await repository.completeSchedule(scheduleId: scheduleId)
  }

  public func fetchMySchedules(tab: CrewLeaderScheduleTabType?, cursor: Int?) async throws -> CrewCursorPage<CrewSchedule> {
    try await repository.fetchMySchedules(tab: tab, cursor: cursor, size: pageSize)
  }

  public func fetchSummary() async throws -> CrewLeaderScheduleSummary {
    try await repository.fetchSummary()
  }

  public func fetchCrewMembers(scheduleId: Int, filter: CrewLeaderMatchFilterType?) async throws -> CrewLeaderScheduleMatches {
    try await repository.fetchCrewMembers(scheduleId: scheduleId, filter: filter)
  }

  /// 서버가 400 으로 거절할 값을 미리 거른다. 모집 기간(3~30일) 같은 게시 조건은 서버가 게시할 때 본다.
  private func validate(_ draft: CrewScheduleDraft) throws {
    let hasOnlyOneCoordinate = (draft.meetingPlaceLatitude == nil) != (draft.meetingPlaceLongitude == nil)
    guard !draft.title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
          draft.endAt > draft.startAt,
          draft.maxParticipants >= 1,
          draft.cost >= 0,
          (draft.targetNote?.count ?? 0) <= maxTargetNoteLength,
          (draft.leaderIntro?.count ?? 0) <= maxLeaderIntroLength,
          !hasOnlyOneCoordinate else {
      throw MercuryError(.crewInvalidRequest)
    }
  }

  private func validate(propertyIds: [Int]) throws {
    guard propertyIds.count <= maxPropertyCount, Set(propertyIds).count == propertyIds.count else {
      throw MercuryError(.crewInvalidRequest)
    }
  }
}

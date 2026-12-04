//
//  CrewLeaderUsecase.swift
//  Domain
//
//  Created by 최수훈 on 10/10/26.
//

import Foundation

import AppFoundation

public final class CrewLeaderUsecase: CrewLeaderUsecasable {
  
  /// 스펙 기본값과 같은 페이지 크기
  private let schedulePageSize = 20
  private let repository: CrewLeaderRepositoriable
  
  public init(repository: CrewLeaderRepositoriable) {
    self.repository = repository
  }
  
  public func fetchMyCrewLeaderInfo() async throws -> CrewLeaderInfo? {
    try await repository.fetchMyCrewLeaderInfo()
  }
  
  public func applyCrewLeader(_ request: CrewLeaderApplyRequest) async throws -> CrewLeaderInfo {
    if let file = request.portfolioFile, file.data.count > CrewAttachmentFile.maxByteCount {
      throw MercuryError(.crewFileTooLarge)
    }
    return try await repository.applyCrewLeader(request)
  }
  
  public func fetchCrewLeader(userId: Int) async throws -> CrewLeaderInfo {
    try await repository.fetchCrewLeader(userId: userId)
  }
  
  public func fetchLeaderSchedules(
    leaderUserId: Int,
    tab: CrewLeaderProfileTabType,
    cursor: Int?
  ) async throws -> CrewCursorPage<CrewSchedule> {
    try await repository.fetchLeaderSchedules(leaderUserId: leaderUserId, tab: tab, cursor: cursor, size: schedulePageSize)
  }
}

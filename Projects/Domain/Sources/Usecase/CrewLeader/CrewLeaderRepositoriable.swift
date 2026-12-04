//
//  CrewLeaderRepositoriable.swift
//  Domain
//
//  Created by 최수훈 on 10/10/26.
//

import Foundation

public protocol CrewLeaderRepositoriable {
  /// 내 크루장 정보. 아직 신청하지 않아 서버에 정보가 없으면(404) nil.
  func fetchMyCrewLeaderInfo() async throws -> CrewLeaderInfo?
  /// 크루장 신청 · 재신청 (multipart). 이미 신청·활동 중이면 crewLeaderAlreadyApplied.
  func applyCrewLeader(_ request: CrewLeaderApplyRequest) async throws -> CrewLeaderInfo
  func updateCrewLeader(_ request: CrewLeaderUpdateRequest) async throws -> CrewLeaderInfo
  func fetchCrewLeader(userId: Int) async throws -> CrewLeaderInfo
  func fetchLeaderSchedules(
    leaderUserId: Int,
    tab: CrewLeaderProfileTabType,
    cursor: Int?,
    size: Int
  ) async throws -> CrewCursorPage<CrewSchedule>
}

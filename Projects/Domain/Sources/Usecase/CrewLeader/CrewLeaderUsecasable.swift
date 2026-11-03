//
//  CrewLeaderUsecasable.swift
//  Domain
//
//  Created by 최수훈 on 10/10/26.
//

import Foundation

public protocol CrewLeaderUsecasable {
  /// 내 크루장 정보. 신청 이력이 없으면 nil.
  func fetchMyCrewLeaderInfo() async throws -> CrewLeaderInfo?
  /// 크루장 신청 · 재신청 (multipart). 이미 신청·활동 중이면 crewLeaderAlreadyApplied.
  func applyCrewLeader(_ request: CrewLeaderApplyRequest) async throws -> CrewLeaderInfo
}

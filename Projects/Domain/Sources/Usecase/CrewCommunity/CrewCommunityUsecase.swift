//
//  CrewCommunityUsecase.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation

public final class CrewCommunityUsecase: CrewCommunityUsecasable {

  /// 스펙 기본값과 같은 페이지 크기
  private let pageSize = 20
  private let noteLength = 1...200
  private let repository: CrewCommunityRepositoriable

  public init(repository: CrewCommunityRepositoriable) {
    self.repository = repository
  }

  public func reportContent(
    targetType: CrewContentReportTargetType,
    targetId: Int,
    reason: CrewContentReportReasonType,
    note: String?
  ) async throws {
    // 기타가 아닌 사유의 내용은 서버가 무시하므로 보내지 않는다.
    guard reason == .etc else {
      return try await repository.reportContent(targetType: targetType, targetId: targetId, reason: reason, note: nil)
    }
    let trimmed = (note ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
    guard noteLength.contains(trimmed.count) else {
      throw MercuryError(.crewInvalidRequest)
    }
    try await repository.reportContent(targetType: targetType, targetId: targetId, reason: reason, note: trimmed)
  }

  public func fetchBlockedUsers(cursor: Int?) async throws -> CrewCursorPage<CrewUserBlock> {
    try await repository.fetchBlockedUsers(cursor: cursor, size: pageSize)
  }

  public func blockUser(targetUserId: Int) async throws -> CrewUserBlock {
    try await repository.blockUser(targetUserId: targetUserId)
  }

  public func unblockUser(targetUserId: Int) async throws {
    try await repository.unblockUser(targetUserId: targetUserId)
  }
}

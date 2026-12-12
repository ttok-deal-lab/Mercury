//
//  SampleCrewCommunityUsecase.swift
//  SettingSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 차단한 사용자 (와이어프레임 v10 의 3명). 해제하면 목록에서 빠진다. 실행 인자 `-blockedEmpty YES` 면 없음
final class SampleCrewCommunityUsecase: CrewCommunityUsecasable, @unchecked Sendable {
  static let shared = SampleCrewCommunityUsecase()

  private lazy var blockedUsers: [CrewUserBlock] = {
    guard !UserDefaults.standard.bool(forKey: "blockedEmpty") else { return [] }
    return [
      CrewUserBlock(targetUserId: 31, nickname: "관악새내기", blockedAt: Self.date(10, 19)),
      CrewUserBlock(targetUserId: 32, nickname: "역세권헌터", blockedAt: Self.date(10, 2)),
      CrewUserBlock(targetUserId: 33, nickname: "경매왕초보", blockedAt: Self.date(9, 21))
    ]
  }()

  private static func date(_ month: Int, _ day: Int) -> Date {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = TimeZone(identifier: "Asia/Seoul") ?? .current
    return calendar.date(from: DateComponents(year: 2026, month: month, day: day, hour: 12)) ?? Date()
  }

  func reportContent(
    targetType: CrewContentReportTargetType,
    targetId: Int,
    reason: CrewContentReportReasonType,
    note: String?
  ) async throws {
    throw SampleUnavailableError(function: "reportContent")
  }

  func fetchBlockedUsers(cursor: Int?) async throws -> CrewCursorPage<CrewUserBlock> {
    CrewCursorPage(items: blockedUsers, hasNext: false, cursor: nil)
  }

  func blockUser(targetUserId: Int) async throws -> CrewUserBlock {
    throw SampleUnavailableError(function: "blockUser")
  }

  func unblockUser(targetUserId: Int) async throws {
    try await Task.sleep(for: .milliseconds(200))
    blockedUsers.removeAll { $0.targetUserId == targetUserId }
  }
}

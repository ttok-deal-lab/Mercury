//
//  SampleCrewCommunityUsecase.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 신고, 차단 샘플. 차단 목록은 메모리에 두어 차단하기(B1-5), 차단한 사용자(B1-7), 댓글 숨김이 서로 맞게 움직인다.
final class SampleCrewCommunityUsecase: CrewCommunityUsecasable, @unchecked Sendable {
  static let shared = SampleCrewCommunityUsecase()

  /// 최근 차단순. 와이어프레임 B1-7 의 세 사람으로 시작한다.
  /// 관악새내기는 댓글 샘플의 관악새내기(33)와 다른 회원으로 두어 댓글 전체(B1-3) 샘플이 그대로 보이게 한다.
  private var blocks: [CrewUserBlock] = [
    CrewUserBlock(targetUserId: 133, nickname: "관악새내기", blockedAt: SampleCrewDate.kst("2026-10-19 12:00")),
    CrewUserBlock(targetUserId: 141, nickname: "역세권헌터", blockedAt: SampleCrewDate.kst("2026-10-02 12:00")),
    CrewUserBlock(targetUserId: 142, nickname: "경매왕초보", blockedAt: SampleCrewDate.kst("2026-09-21 12:00"))
  ]
  /// 신고한 대상 (같은 대상은 한 번만)
  private var reportedTargets = Set<String>()
  private let pageSize = 20

  /// 댓글, 리뷰 샘플이 숨길 회원
  var blockedUserIDs: Set<Int> {
    Set(blocks.map(\.targetUserId))
  }

  func reportContent(
    targetType: CrewContentReportTargetType,
    targetId: Int,
    reason: CrewContentReportReasonType,
    note: String?
  ) async throws {
    try await Task.sleep(for: .milliseconds(300))
    let key = "\(targetType.rawValue)-\(targetId)"
    guard reportedTargets.insert(key).inserted else {
      throw CrewServerError(code: .contentReportDuplicated, statusCode: 409)
    }
  }

  func fetchBlockedUsers(cursor: Int?) async throws -> CrewCursorPage<CrewUserBlock> {
    let offset = cursor ?? 0
    let page = Array(blocks.dropFirst(offset).prefix(pageSize))
    let nextOffset = offset + page.count
    return CrewCursorPage(
      items: page,
      hasNext: nextOffset < blocks.count,
      cursor: nextOffset < blocks.count ? nextOffset : nil,
      totalCount: cursor == nil ? blocks.count : nil
    )
  }

  func blockUser(targetUserId: Int) async throws -> CrewUserBlock {
    try await Task.sleep(for: .milliseconds(300))
    if let block = blocks.first(where: { $0.targetUserId == targetUserId }) {
      return block
    }
    let block = CrewUserBlock(
      targetUserId: targetUserId,
      nickname: SampleCrewCommentUsecase.shared.nickname(userID: targetUserId),
      blockedAt: Date()
    )
    blocks.insert(block, at: 0)
    return block
  }

  func unblockUser(targetUserId: Int) async throws {
    try await Task.sleep(for: .milliseconds(200))
    blocks.removeAll { $0.targetUserId == targetUserId }
  }
}

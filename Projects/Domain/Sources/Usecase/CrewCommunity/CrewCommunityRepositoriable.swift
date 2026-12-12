//
//  CrewCommunityRepositoriable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public protocol CrewCommunityRepositoriable {
  func reportContent(
    targetType: CrewContentReportTargetType,
    targetId: Int,
    reason: CrewContentReportReasonType,
    note: String?
  ) async throws
  func fetchBlockedUsers(cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewUserBlock>
  func blockUser(targetUserId: Int) async throws -> CrewUserBlock
  func unblockUser(targetUserId: Int) async throws
}

//
//  CrewCommunityUsecasable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public protocol CrewCommunityUsecasable {
  /// 신고. 기타 사유는 내용(1~200자)이 있어야 한다.
  /// 같은 대상을 이미 신고했으면 CrewServerError(.contentReportDuplicated) 로 실패한다.
  func reportContent(
    targetType: CrewContentReportTargetType,
    targetId: Int,
    reason: CrewContentReportReasonType,
    note: String?
  ) async throws
  /// 차단한 사용자 (최근 차단순)
  func fetchBlockedUsers(cursor: Int?) async throws -> CrewCursorPage<CrewUserBlock>
  /// 차단. 서로의 댓글과 리뷰가 보이지 않고, 크루장을 차단하면 그 크루장의 크루도 보이지 않는다.
  func blockUser(targetUserId: Int) async throws -> CrewUserBlock
  func unblockUser(targetUserId: Int) async throws
}

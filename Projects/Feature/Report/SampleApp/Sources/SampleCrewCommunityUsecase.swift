//
//  SampleCrewCommunityUsecase.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 샘플앱용 CrewCommunityUsecasable. 화면을 만드는 story 에서 필요한 응답을 채운다.
final class SampleCrewCommunityUsecase: CrewCommunityUsecasable, @unchecked Sendable {
  static let shared = SampleCrewCommunityUsecase()

  func reportContent( targetType: CrewContentReportTargetType, targetId: Int, reason: CrewContentReportReasonType, note: String? ) async throws {
    throw SampleUnavailableError(function: "reportContent")
  }

  func fetchBlockedUsers(cursor: Int?) async throws -> CrewCursorPage<CrewUserBlock> {
    throw SampleUnavailableError(function: "fetchBlockedUsers")
  }

  func blockUser(targetUserId: Int) async throws -> CrewUserBlock {
    throw SampleUnavailableError(function: "blockUser")
  }

  func unblockUser(targetUserId: Int) async throws {
    throw SampleUnavailableError(function: "unblockUser")
  }
}

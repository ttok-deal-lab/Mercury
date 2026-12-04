//
//  SampleCrewReviewUsecase.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 샘플앱용 CrewReviewUsecasable. 화면을 만드는 story 에서 필요한 응답을 채운다.
final class SampleCrewReviewUsecase: CrewReviewUsecasable, @unchecked Sendable {
  static let shared = SampleCrewReviewUsecase()

  func fetchReviews(leaderUserId: Int, cursor: Int?) async throws -> CrewCursorPage<CrewReview> {
    throw SampleUnavailableError(function: "fetchReviews")
  }

  func fetchMyReview(id: Int) async throws -> CrewReview {
    throw SampleUnavailableError(function: "fetchMyReview")
  }

  func createReview(matchId: Int, rating: Double, content: String, visibility: CrewReviewVisibilityType) async throws -> CrewReview {
    throw SampleUnavailableError(function: "createReview")
  }

  func updateReview(id: Int, rating: Double, content: String, visibility: CrewReviewVisibilityType) async throws -> CrewReview {
    throw SampleUnavailableError(function: "updateReview")
  }

  func replyToReview(id: Int, content: String) async throws -> CrewReview {
    throw SampleUnavailableError(function: "replyToReview")
  }
}

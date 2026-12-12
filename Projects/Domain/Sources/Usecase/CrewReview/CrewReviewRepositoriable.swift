//
//  CrewReviewRepositoriable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public protocol CrewReviewRepositoriable {
  func fetchReviews(leaderUserId: Int, cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewReview>
  func fetchMyReview(id: Int) async throws -> CrewReview
  func createReview(matchId: Int, rating: Double, content: String, visibility: CrewReviewVisibilityType) async throws -> CrewReview
  func updateReview(id: Int, rating: Double, content: String, visibility: CrewReviewVisibilityType) async throws -> CrewReview
  func replyToReview(id: Int, content: String) async throws -> CrewReview
}

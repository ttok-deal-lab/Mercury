//
//  CrewReviewUsecasable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public protocol CrewReviewUsecasable {
  /// 크루장이 받은 리뷰 (공개 리뷰, 최신순)
  func fetchReviews(leaderUserId: Int, cursor: Int?) async throws -> CrewCursorPage<CrewReview>
  /// 내가 쓴 리뷰 한 건 (수정 화면을 채울 때)
  func fetchMyReview(id: Int) async throws -> CrewReview
  /// 리뷰 작성. 평점은 0.5~5.0 의 0.5 단위, 내용은 앞뒤 공백을 빼고 1~500자. 이미 썼으면 409
  func createReview(matchId: Int, rating: Double, content: String, visibility: CrewReviewVisibilityType) async throws -> CrewReview
  /// 리뷰 수정. 숨겨진 리뷰는 403 으로 실패한다.
  func updateReview(id: Int, rating: Double, content: String, visibility: CrewReviewVisibilityType) async throws -> CrewReview
  /// 크루장 답글. 리뷰 하나에 한 번만 달 수 있다 (이미 달았으면 409).
  func replyToReview(id: Int, content: String) async throws -> CrewReview
}

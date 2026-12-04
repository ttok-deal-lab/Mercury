//
//  CrewReviewUsecase.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation

public final class CrewReviewUsecase: CrewReviewUsecasable {

  /// 스펙 기본값과 같은 페이지 크기
  private let pageSize = 10
  private let contentLength = 1...500
  private let repository: CrewReviewRepositoriable

  public init(repository: CrewReviewRepositoriable) {
    self.repository = repository
  }

  public func fetchReviews(leaderUserId: Int, cursor: Int?) async throws -> CrewCursorPage<CrewReview> {
    try await repository.fetchReviews(leaderUserId: leaderUserId, cursor: cursor, size: pageSize)
  }

  public func fetchMyReview(id: Int) async throws -> CrewReview {
    try await repository.fetchMyReview(id: id)
  }

  public func createReview(
    matchId: Int,
    rating: Double,
    content: String,
    visibility: CrewReviewVisibilityType
  ) async throws -> CrewReview {
    let content = try validated(rating: rating, content: content, visibility: visibility)
    return try await repository.createReview(matchId: matchId, rating: rating, content: content, visibility: visibility)
  }

  public func updateReview(
    id: Int,
    rating: Double,
    content: String,
    visibility: CrewReviewVisibilityType
  ) async throws -> CrewReview {
    let content = try validated(rating: rating, content: content, visibility: visibility)
    return try await repository.updateReview(id: id, rating: rating, content: content, visibility: visibility)
  }

  public func replyToReview(id: Int, content: String) async throws -> CrewReview {
    let trimmed = content.trimmingCharacters(in: .whitespacesAndNewlines)
    guard !trimmed.isEmpty else {
      throw MercuryError(.crewInvalidRequest)
    }
    return try await repository.replyToReview(id: id, content: trimmed)
  }

  /// 평점 0.5~5.0 의 0.5 단위, 내용 1~500자, 공개 범위는 공개 또는 나만 보기
  private func validated(rating: Double, content: String, visibility: CrewReviewVisibilityType) throws -> String {
    let trimmed = content.trimmingCharacters(in: .whitespacesAndNewlines)
    let doubled = rating * 2
    guard (0.5...5.0).contains(rating),
          doubled == doubled.rounded(),
          contentLength.contains(trimmed.count),
          visibility != .blocked else {
      throw MercuryError(.crewInvalidRequest)
    }
    return trimmed
  }
}

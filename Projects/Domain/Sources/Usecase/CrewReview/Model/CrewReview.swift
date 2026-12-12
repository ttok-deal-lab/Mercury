//
//  CrewReview.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 임장 리뷰. 참가 한 건에 하나씩 쓴다.
public struct CrewReview: Sendable, Identifiable, Equatable {
  public let id: Int
  public let crewMatchId: Int
  public let crewLeaderUserId: Int
  /// 작성자 회원 ID
  public let userId: Int
  /// 작성자 닉네임
  public let nickname: String?
  /// 0.5~5.0, 0.5 단위
  public let rating: Double
  public let content: String
  /// 크루장 답글. 없으면 nil
  public let leaderReply: String?
  public let repliedAt: Date?
  public let visibility: CrewReviewVisibilityType
  public let createdAt: Date?
  public let updatedAt: Date?

  public init(
    id: Int,
    crewMatchId: Int,
    crewLeaderUserId: Int,
    userId: Int,
    nickname: String?,
    rating: Double,
    content: String,
    leaderReply: String?,
    repliedAt: Date?,
    visibility: CrewReviewVisibilityType,
    createdAt: Date?,
    updatedAt: Date?
  ) {
    self.id = id
    self.crewMatchId = crewMatchId
    self.crewLeaderUserId = crewLeaderUserId
    self.userId = userId
    self.nickname = nickname
    self.rating = rating
    self.content = content
    self.leaderReply = leaderReply
    self.repliedAt = repliedAt
    self.visibility = visibility
    self.createdAt = createdAt
    self.updatedAt = updatedAt
  }
}

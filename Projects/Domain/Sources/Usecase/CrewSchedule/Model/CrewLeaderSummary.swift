//
//  CrewLeaderSummary.swift
//  Domain
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

/// 크루 목록, 상세에 함께 오는 크루장 요약
public struct CrewLeaderSummary: Sendable, Equatable {
  public let crewLeaderUserId: Int
  public let leaderName: String
  /// 서명 URL (1시간). 없으면 nil
  public let profileImageURL: URL?
  public let averageRating: Double
  /// 0 이면 신규
  public let reviewCount: Int
  /// 진행 크루 수 (모집 중, 성사, 완료)
  public let crewCount: Int?
  
  public init(
    crewLeaderUserId: Int,
    leaderName: String,
    profileImageURL: URL?,
    averageRating: Double,
    reviewCount: Int,
    crewCount: Int?
  ) {
    self.crewLeaderUserId = crewLeaderUserId
    self.leaderName = leaderName
    self.profileImageURL = profileImageURL
    self.averageRating = averageRating
    self.reviewCount = reviewCount
    self.crewCount = crewCount
  }
}

//
//  CrewReviewDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewReviewDTO: Decodable {
  let crewReviewId: Int?
  let crewMatchId: Int?
  let crewLeaderUserId: Int?
  let userId: Int?
  let nickname: String?
  let rating: Double?
  let content: String?
  let crewLeaderReply: String?
  let repliedAt: String?
  let visibility: String?
  let createdAt: String?
  let updatedAt: String?

  func toCrewReview() -> CrewReview? {
    guard let crewReviewId else { return nil }
    return CrewReview(
      id: crewReviewId,
      crewMatchId: crewMatchId ?? 0,
      crewLeaderUserId: crewLeaderUserId ?? 0,
      userId: userId ?? 0,
      nickname: nickname?.nilIfEmpty,
      rating: rating ?? 0,
      content: content ?? "",
      leaderReply: crewLeaderReply?.nilIfEmpty,
      repliedAt: CrewDateFormat.parseDateTime(repliedAt),
      visibility: visibility.flatMap(CrewReviewVisibilityType.init(rawValue:)) ?? .public,
      createdAt: CrewDateFormat.parseDateTime(createdAt),
      updatedAt: CrewDateFormat.parseDateTime(updatedAt)
    )
  }
}

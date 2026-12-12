//
//  CrewLeaderSummaryDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

import Domain

struct CrewLeaderSummaryDTO: Decodable {
  let crewLeaderUserId: Int?
  let leaderName: String?
  let profileImageUrl: String?
  let averageRating: Double?
  let reviewCount: Int?
  let crewCount: Int?
  
  func toCrewLeaderSummary() -> CrewLeaderSummary? {
    guard let crewLeaderUserId else { return nil }
    return CrewLeaderSummary(
      crewLeaderUserId: crewLeaderUserId,
      leaderName: leaderName ?? "",
      profileImageURL: profileImageUrl.flatMap { URL(string: $0) },
      averageRating: averageRating ?? 0,
      reviewCount: reviewCount ?? 0,
      crewCount: crewCount
    )
  }
}

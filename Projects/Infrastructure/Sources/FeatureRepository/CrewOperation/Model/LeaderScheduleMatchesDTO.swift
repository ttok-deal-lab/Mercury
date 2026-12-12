//
//  LeaderScheduleMatchesDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct LeaderScheduleMatchesDTO: Decodable {
  let matches: [CrewMatchDTO]?
  let counts: LeaderMatchCountsDTO?

  func toCrewLeaderScheduleMatches() -> CrewLeaderScheduleMatches {
    CrewLeaderScheduleMatches(
      matches: (matches ?? []).compactMap { $0.toCrewMatch() },
      counts: counts?.toCrewLeaderMatchCounts() ?? CrewLeaderMatchCounts(total: 0, confirmed: 0, pendingPayment: 0, cancelled: 0)
    )
  }
}

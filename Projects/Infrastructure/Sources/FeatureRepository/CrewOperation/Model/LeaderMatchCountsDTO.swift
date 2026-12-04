//
//  LeaderMatchCountsDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct LeaderMatchCountsDTO: Decodable {
  let total: Int?
  let confirmed: Int?
  let pendingPayment: Int?
  let cancelled: Int?

  func toCrewLeaderMatchCounts() -> CrewLeaderMatchCounts {
    CrewLeaderMatchCounts(
      total: total ?? 0,
      confirmed: confirmed ?? 0,
      pendingPayment: pendingPayment ?? 0,
      cancelled: cancelled ?? 0
    )
  }
}

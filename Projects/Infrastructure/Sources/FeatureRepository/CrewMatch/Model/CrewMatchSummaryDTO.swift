//
//  CrewMatchSummaryDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewMatchSummaryDTO: Decodable {
  let inProgressCount: Int?
  let first: CrewMatchDTO?
  let completedCount: Int?
  let myReportCount: Int?
  let leaderReportCount: Int?

  func toCrewMatchSummary() -> CrewMatchSummary {
    CrewMatchSummary(
      inProgressCount: inProgressCount ?? 0,
      first: first?.toCrewMatch(),
      completedCount: completedCount ?? 0,
      myReportCount: myReportCount ?? 0,
      leaderReportCount: leaderReportCount ?? 0
    )
  }
}

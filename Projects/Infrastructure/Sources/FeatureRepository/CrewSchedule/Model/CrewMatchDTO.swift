//
//  CrewMatchDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

import Domain

struct CrewMatchDTO: Decodable {
  let crewMatchId: Int?
  let crewScheduleId: Int?
  let crewLeaderUserId: Int?
  let participantCount: Int?
  let status: String?
  
  func toCrewMatch() -> CrewMatch? {
    guard let crewMatchId, let crewScheduleId else { return nil }
    return CrewMatch(
      id: crewMatchId,
      crewScheduleId: crewScheduleId,
      crewLeaderUserId: crewLeaderUserId ?? 0,
      participantCount: participantCount ?? 1,
      status: status.flatMap(CrewMatchStatusType.init(rawValue:))
    )
  }
}

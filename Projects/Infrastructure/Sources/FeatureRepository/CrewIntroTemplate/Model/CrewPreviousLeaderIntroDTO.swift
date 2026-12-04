//
//  CrewPreviousLeaderIntroDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewPreviousLeaderIntroDTO: Decodable {
  let crewScheduleId: Int?
  let title: String?
  let scheduleDate: String?
  let status: String?
  let leaderIntro: String?

  func toCrewPreviousLeaderIntro() -> CrewPreviousLeaderIntro? {
    guard let crewScheduleId else { return nil }
    return CrewPreviousLeaderIntro(
      crewScheduleId: crewScheduleId,
      title: title ?? "",
      scheduleDate: CrewDateFormat.parseDate(scheduleDate),
      status: status.flatMap(CrewScheduleStatusType.init(rawValue:)),
      leaderIntro: leaderIntro ?? ""
    )
  }
}

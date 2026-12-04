//
//  LeaderScheduleSummaryDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct LeaderScheduleSummaryDTO: Decodable {
  let tabCounts: [String: Int]?
  let statusCounts: [String: Int]?
  let operatingCount: Int?
  let closingSoon: CrewScheduleDTO?

  func toCrewLeaderScheduleSummary() -> CrewLeaderScheduleSummary {
    var tabs: [CrewLeaderScheduleTabType: Int] = [:]
    for (key, count) in tabCounts ?? [:] {
      if let tab = CrewLeaderScheduleTabType(rawValue: key) {
        tabs[tab] = count
      }
    }
    var statuses: [CrewScheduleStatusType: Int] = [:]
    for (key, count) in statusCounts ?? [:] {
      if let status = CrewScheduleStatusType(rawValue: key) {
        statuses[status] = count
      }
    }
    return CrewLeaderScheduleSummary(
      tabCounts: tabs,
      statusCounts: statuses,
      operatingCount: operatingCount ?? 0,
      closingSoon: closingSoon?.toCrewSchedule()
    )
  }
}

//
//  CrewReportTabDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewReportTabDTO: Decodable {
  let leaderReports: [CrewReportPreviewDTO]?
  let memberReports: [CrewReportDTO]?
  let lockedMemberReportCount: Int?
  let myReports: [CrewMyReportDTO]?

  func toCrewReportTab() -> CrewReportTab {
    CrewReportTab(
      leaderReports: (leaderReports ?? []).compactMap { $0.toCrewLeaderReport() },
      memberReports: (memberReports ?? []).compactMap { $0.toCrewReport() },
      lockedMemberReportCount: lockedMemberReportCount ?? 0,
      myReports: (myReports ?? []).compactMap { $0.toCrewMyReport() }
    )
  }
}

//
//  CrewOrderReportDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewOrderReportDTO: Decodable {
  let reportId: Int?
  let crewScheduleId: Int?
  let title: String?
  let targetName: String?
  let leaderName: String?
  let priceType: String?

  func toCrewOrderReport() -> CrewOrderReport? {
    guard let reportId else { return nil }
    return CrewOrderReport(
      reportId: reportId,
      crewScheduleId: crewScheduleId ?? 0,
      title: title ?? "",
      targetName: targetName?.nilIfEmpty,
      leaderName: leaderName?.nilIfEmpty,
      priceType: priceType.flatMap(CrewReportPriceType.init(rawValue:))
    )
  }
}

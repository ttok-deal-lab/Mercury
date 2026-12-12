//
//  CrewMyReportDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

import Domain

struct CrewMyReportDTO: Decodable {
  let reportId: Int?
  let propertyId: Int?
  let targetName: String?
  let visibility: String?
  
  func toCrewMyReport() -> CrewMyReport? {
    guard let reportId else { return nil }
    return CrewMyReport(
      id: reportId,
      propertyId: propertyId,
      targetName: targetName?.nilIfEmpty,
      // 서버 기본값과 같게: 모르는 값은 크루원만
      visibility: visibility.flatMap(CrewReportVisibilityType.init(rawValue:)) ?? .crewOnly
    )
  }
}

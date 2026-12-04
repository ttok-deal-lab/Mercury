//
//  CrewScheduleViewerDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

import Domain

struct CrewScheduleViewerDTO: Decodable {
  let role: String?
  let match: CrewViewerMatchDTO?
  let reviewWritten: Bool?
  let reviewId: Int?
  let openAlarmed: Bool?
  let myReports: [CrewMyReportDTO]?
  let blockedByLeader: Bool?
  
  func toCrewScheduleViewer() -> CrewScheduleViewer {
    CrewScheduleViewer(
      role: role.flatMap(CrewViewerRoleType.init(rawValue:)) ?? .guest,
      match: match?.toCrewViewerMatch(),
      isOpenAlarmed: openAlarmed ?? false,
      myReports: (myReports ?? []).compactMap { $0.toCrewMyReport() },
      isReviewWritten: reviewWritten ?? false,
      reviewId: reviewId,
      isBlockedByLeader: blockedByLeader ?? false
    )
  }
}

//
//  CrewReportDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewReportDTO: Decodable {
  let reportId: Int?
  let crewScheduleId: Int?
  let crewLeaderUserId: Int?
  let userId: Int?
  let userType: String?
  let propertyId: Int?
  let title: String?
  let previewText: String?
  let price: Int?
  let memberPrice: Int?
  let likeCount: Int?
  let fileName: String?
  let fileSize: Int?
  let description: String?
  let status: String?
  let visibility: String?
  let downloadCount: Int?
  let createdAt: String?
  let updatedAt: String?
  let targetName: String?
  let nickname: String?
  let pageCount: Int?
  let previewPageCount: Int?
  let scheduleTitle: String?

  func toCrewReport() -> CrewReport? {
    guard let reportId else { return nil }
    return CrewReport(
      id: reportId,
      crewScheduleId: crewScheduleId ?? 0,
      crewLeaderUserId: crewLeaderUserId ?? 0,
      userId: userId ?? 0,
      authorType: userType.flatMap(CrewUserType.init(rawValue:)),
      nickname: nickname?.nilIfEmpty,
      propertyId: propertyId,
      targetName: targetName?.nilIfEmpty,
      title: title ?? "",
      previewText: previewText?.nilIfEmpty,
      description: description?.nilIfEmpty,
      likeCount: likeCount ?? 0,
      fileName: fileName?.nilIfEmpty,
      fileSize: fileSize,
      status: status.flatMap(CrewReportStatusType.init(rawValue:)),
      // 서버 기본값과 같게: 모르는 값은 크루원만
      visibility: visibility.flatMap(CrewReportVisibilityType.init(rawValue:)) ?? .crewOnly,
      createdAt: CrewDateFormat.parseDateTime(createdAt),
      scheduleTitle: scheduleTitle?.nilIfEmpty
    )
  }
}

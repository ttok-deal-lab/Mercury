//
//  CrewReportPreviewDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 크루장 보고서 (서버 스키마 이름은 CrewReportPreview)
struct CrewReportPreviewDTO: Decodable {
  let reportId: Int?
  let crewScheduleId: Int?
  let scheduleTitle: String?
  let crewLeaderUserId: Int?
  let leaderName: String?
  let propertyId: Int?
  let targetName: String?
  let title: String?
  let previewText: String?
  let likeCount: Int?
  let price: Int?
  let memberPrice: Int?
  let applicablePrice: Int?
  let purchased: Bool?
  let liked: Bool?
  let createdAt: String?
  let pageCount: Int?
  let previewPageCount: Int?
  let fileName: String?
  let fileSize: Int?
  let sales: CrewReportSalesDTO?

  func toCrewLeaderReport() -> CrewLeaderReport? {
    guard let reportId else { return nil }
    let price = price ?? 0
    return CrewLeaderReport(
      id: reportId,
      crewScheduleId: crewScheduleId ?? 0,
      scheduleTitle: scheduleTitle?.nilIfEmpty,
      crewLeaderUserId: crewLeaderUserId ?? 0,
      leaderName: leaderName?.nilIfEmpty,
      propertyId: propertyId,
      targetName: targetName?.nilIfEmpty,
      title: title ?? "",
      previewText: previewText?.nilIfEmpty,
      likeCount: likeCount ?? 0,
      price: price,
      memberPrice: memberPrice ?? price,
      applicablePrice: applicablePrice ?? price,
      isPurchased: purchased ?? false,
      isLiked: liked ?? false,
      createdAt: CrewDateFormat.parseDateTime(createdAt),
      pageCount: pageCount,
      previewPageCount: previewPageCount ?? 0,
      fileName: fileName?.nilIfEmpty,
      fileSize: fileSize,
      sales: sales?.toCrewReportSales()
    )
  }
}

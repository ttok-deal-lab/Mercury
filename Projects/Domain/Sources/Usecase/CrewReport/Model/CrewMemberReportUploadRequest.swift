//
//  CrewMemberReportUploadRequest.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루원 보고서 등록 (대상 한 곳에 하나)
public struct CrewMemberReportUploadRequest: Sendable {
  public let scheduleId: Int
  /// PDF, 5MB 이하
  public let file: CrewAttachmentFile
  public let title: String
  /// 대상 물건. nil 이면 그 밖의 임장 대상
  public let propertyId: Int?
  public let visibility: CrewReportVisibilityType

  public init(scheduleId: Int, file: CrewAttachmentFile, title: String, propertyId: Int?, visibility: CrewReportVisibilityType) {
    self.scheduleId = scheduleId
    self.file = file
    self.title = title
    self.propertyId = propertyId
    self.visibility = visibility
  }
}

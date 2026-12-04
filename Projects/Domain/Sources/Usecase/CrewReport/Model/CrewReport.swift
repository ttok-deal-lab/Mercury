//
//  CrewReport.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 올린 보고서 한 건. 크루원 보고서 목록, 등록 응답, 좋아요 응답이 함께 쓴다.
public struct CrewReport: Sendable, Identifiable, Equatable {
  public let id: Int
  public let crewScheduleId: Int
  public let crewLeaderUserId: Int
  /// 작성자 회원 ID
  public let userId: Int
  public let authorType: CrewUserType?
  /// 작성자 닉네임 (크루원 보고서)
  public let nickname: String?
  /// 대상 물건. nil 이면 그 밖의 임장 대상
  public let propertyId: Int?
  public let targetName: String?
  public let title: String
  public let previewText: String?
  public let description: String?
  public let likeCount: Int
  public let fileName: String?
  /// 파일 크기(바이트)
  public let fileSize: Int?
  public let status: CrewReportStatusType?
  public let visibility: CrewReportVisibilityType
  public let createdAt: Date?
  /// 크루 제목 (내가 올린 보고서 목록에서만)
  public let scheduleTitle: String?

  public init(
    id: Int,
    crewScheduleId: Int,
    crewLeaderUserId: Int,
    userId: Int,
    authorType: CrewUserType?,
    nickname: String?,
    propertyId: Int?,
    targetName: String?,
    title: String,
    previewText: String?,
    description: String?,
    likeCount: Int,
    fileName: String?,
    fileSize: Int?,
    status: CrewReportStatusType?,
    visibility: CrewReportVisibilityType,
    createdAt: Date?,
    scheduleTitle: String?
  ) {
    self.id = id
    self.crewScheduleId = crewScheduleId
    self.crewLeaderUserId = crewLeaderUserId
    self.userId = userId
    self.authorType = authorType
    self.nickname = nickname
    self.propertyId = propertyId
    self.targetName = targetName
    self.title = title
    self.previewText = previewText
    self.description = description
    self.likeCount = likeCount
    self.fileName = fileName
    self.fileSize = fileSize
    self.status = status
    self.visibility = visibility
    self.createdAt = createdAt
    self.scheduleTitle = scheduleTitle
  }
}

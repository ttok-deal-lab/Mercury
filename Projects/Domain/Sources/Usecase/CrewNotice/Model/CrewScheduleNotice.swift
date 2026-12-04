//
//  CrewScheduleNotice.swift
//  Domain
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

/// 크루장 공지. 크루장과 참가 확정 크루원만 본다.
public struct CrewScheduleNotice: Sendable, Identifiable, Equatable {
  public let id: Int
  public let crewScheduleId: Int
  public let authorType: CrewNoticeAuthorType
  /// 크루장 이름 (크루장 공지만)
  public let authorName: String?
  public let content: String
  public let createdAt: Date?
  public let updatedAt: Date?
  
  public init(
    id: Int,
    crewScheduleId: Int,
    authorType: CrewNoticeAuthorType,
    authorName: String?,
    content: String,
    createdAt: Date?,
    updatedAt: Date?
  ) {
    self.id = id
    self.crewScheduleId = crewScheduleId
    self.authorType = authorType
    self.authorName = authorName
    self.content = content
    self.createdAt = createdAt
    self.updatedAt = updatedAt
  }
}

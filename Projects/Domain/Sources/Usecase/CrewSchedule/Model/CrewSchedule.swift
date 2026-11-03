//
//  CrewSchedule.swift
//  Domain
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

/// 임장크루 (서버 CrewSchedule)
public struct CrewSchedule: Sendable, Identifiable {
  public let id: Int
  public let crewLeaderUserId: Int
  public let title: String
  public let description: String?
  public let status: CrewScheduleStatusType?
  public let province: String
  public let city: String
  public let district: String
  public let meetingStartAt: Date?
  public let meetingEndAt: Date?
  public let maxParticipants: Int
  /// 확정 인원
  public let currentParticipants: Int
  /// 성사 최소 인원
  public let requiredParticipants: Int
  /// 1인 참가비(원), 0 = 무료
  public let cost: Int
  public let propertyIds: [Int]
  public let recruitEndAt: Date?
  public let meetingPlace: String?
  public let operationNotice: String?
  
  public init(
    id: Int,
    crewLeaderUserId: Int,
    title: String,
    description: String?,
    status: CrewScheduleStatusType?,
    province: String,
    city: String,
    district: String,
    meetingStartAt: Date?,
    meetingEndAt: Date?,
    maxParticipants: Int,
    currentParticipants: Int,
    requiredParticipants: Int,
    cost: Int,
    propertyIds: [Int],
    recruitEndAt: Date?,
    meetingPlace: String?,
    operationNotice: String?
  ) {
    self.id = id
    self.crewLeaderUserId = crewLeaderUserId
    self.title = title
    self.description = description
    self.status = status
    self.province = province
    self.city = city
    self.district = district
    self.meetingStartAt = meetingStartAt
    self.meetingEndAt = meetingEndAt
    self.maxParticipants = maxParticipants
    self.currentParticipants = currentParticipants
    self.requiredParticipants = requiredParticipants
    self.cost = cost
    self.propertyIds = propertyIds
    self.recruitEndAt = recruitEndAt
    self.meetingPlace = meetingPlace
    self.operationNotice = operationNotice
  }
}

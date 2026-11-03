//
//  CrewScheduleCreateRequest.swift
//  Domain
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

/// 크루 만들기 입력. 날짜·시간 문자열 변환은 Repository 가 서버 형식(yyyy-MM-dd · HH:mm) 으로 한다.
public struct CrewScheduleCreateRequest: Sendable {
  public let title: String
  /// 임장 시작 일시. scheduleDate · startTime 이 된다.
  public let startAt: Date
  /// 임장 종료 일시. 같은 날의 endTime 이 된다.
  public let endAt: Date
  public let maxParticipants: Int
  public let cost: Int
  public let description: String?
  public let province: String
  public let city: String
  public let district: String
  public let recruitEndAt: Date?
  public let meetingPlace: String?
  public let operationNotice: String?
  /// 방문 순서대로, 최대 10개
  public let propertyIds: [Int]
  
  public init(
    title: String,
    startAt: Date,
    endAt: Date,
    maxParticipants: Int,
    cost: Int,
    description: String?,
    province: String,
    city: String,
    district: String,
    recruitEndAt: Date?,
    meetingPlace: String?,
    operationNotice: String?,
    propertyIds: [Int] = []
  ) {
    self.title = title
    self.startAt = startAt
    self.endAt = endAt
    self.maxParticipants = maxParticipants
    self.cost = cost
    self.description = description
    self.province = province
    self.city = city
    self.district = district
    self.recruitEndAt = recruitEndAt
    self.meetingPlace = meetingPlace
    self.operationNotice = operationNotice
    self.propertyIds = propertyIds
  }
}

//
//  CrewScheduleDraft.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 모집 글에 적는 내용. 크루 만들기와 수정이 함께 쓴다.
public struct CrewScheduleDraft: Sendable, Equatable {
  public var title: String
  /// 임장 시작, 끝 (같은 날)
  public var startAt: Date
  public var endAt: Date
  /// 정원
  public var maxParticipants: Int
  /// 1인 참가비(원). 0 은 무료
  public var cost: Int
  /// 크루 소개 (공개)
  public var description: String?
  public var province: String
  public var city: String
  public var district: String
  /// 모집 시작 예약. nil 이면 게시하자마자 모집한다.
  public var recruitStartAt: Date?
  /// 모집 마감. 그날 끝(24:00)은 다음 날 0시로 넣는다. 게시할 때는 꼭 있어야 한다.
  public var recruitEndAt: Date?
  public var analysisTopics: [CrewAnalysisTopicType]
  /// 그 밖의 임장 대상 (300자)
  public var targetNote: String?
  /// 크루장 소개 (2,000자)
  public var leaderIntro: String?
  /// 소개를 불러온 내 템플릿. 이전 크루에서 불러왔거나 직접 썼으면 nil
  public var introTemplateId: Int?
  /// 모임 장소 (참가 확정자에게만 공개)
  public var meetingPlace: String?
  public var meetingPlaceAddress: String?
  public var meetingPlaceLatitude: Double?
  public var meetingPlaceLongitude: Double?
  /// 준비사항 (참가 확정자에게만 공개)
  public var operationNotice: String?
  /// 대상 물건 (방문 순서, 10개까지)
  public var propertyIds: [Int]

  public init(
    title: String,
    startAt: Date,
    endAt: Date,
    maxParticipants: Int,
    cost: Int,
    description: String? = nil,
    province: String,
    city: String,
    district: String,
    recruitStartAt: Date? = nil,
    recruitEndAt: Date? = nil,
    analysisTopics: [CrewAnalysisTopicType] = [],
    targetNote: String? = nil,
    leaderIntro: String? = nil,
    introTemplateId: Int? = nil,
    meetingPlace: String? = nil,
    meetingPlaceAddress: String? = nil,
    meetingPlaceLatitude: Double? = nil,
    meetingPlaceLongitude: Double? = nil,
    operationNotice: String? = nil,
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
    self.recruitStartAt = recruitStartAt
    self.recruitEndAt = recruitEndAt
    self.analysisTopics = analysisTopics
    self.targetNote = targetNote
    self.leaderIntro = leaderIntro
    self.introTemplateId = introTemplateId
    self.meetingPlace = meetingPlace
    self.meetingPlaceAddress = meetingPlaceAddress
    self.meetingPlaceLatitude = meetingPlaceLatitude
    self.meetingPlaceLongitude = meetingPlaceLongitude
    self.operationNotice = operationNotice
    self.propertyIds = propertyIds
  }
}

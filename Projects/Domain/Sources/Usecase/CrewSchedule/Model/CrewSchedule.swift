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
  /// 크루 소개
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
  /// 결제 대기 인원. 결제 시간 동안 자리를 차지한다.
  public let pendingParticipants: Int
  /// 성사 최소 인원
  public let requiredParticipants: Int
  /// 남은 자리 = 정원 − 확정 − 결제 대기. 0 이면 정원 마감
  public let remainingSeats: Int
  /// 1인 참가비(원), 0 = 무료
  public let cost: Int
  /// 모집 시작 일시. 지금보다 뒤면 모집예정
  public let recruitStartAt: Date?
  public let recruitEndAt: Date?
  public let analysisTopics: [CrewAnalysisTopicType]
  /// 그 밖의 임장 대상 (경매 물건이 아닌 일반 물건, 지역)
  public let targetNote: String?
  /// 대상 물건 sales.id, 방문 순서
  public let propertyIds: [Int]
  /// 대상 물건 수. 0 이고 targetNote 가 있으면 직접 입력만 한 크루
  public let propertyCount: Int
  /// 대상 물건 카드, 방문 순서 (상세 응답만)
  public let properties: [CrewProperty]
  public let leader: CrewLeaderSummary?
  /// 크루장 소개 (상세 응답만)
  public let leaderIntro: String?
  /// 소개를 불러온 템플릿 (상세 응답만)
  public let introTemplateId: Int?
  /// 모임 장소 이름. 크루장과 참가 확정 크루원에게만 온다.
  public let meetingPlace: String?
  public let meetingPlaceAddress: String?
  public let meetingPlaceLatitude: Double?
  public let meetingPlaceLongitude: Double?
  /// 준비사항. 크루장과 참가 확정 크루원에게만 온다.
  public let operationNotice: String?
  /// 최신 크루장 공지 (상세 응답, 크루장과 참가 확정 크루원만)
  public let latestNotice: CrewScheduleNotice?
  /// 보는 사람 상태 (상세 응답만)
  public let viewer: CrewScheduleViewer?
  public let publishedAt: Date?
  public let closedAt: Date?
  public let completedAt: Date?
  public let cancelledAt: Date?
  /// 취소 글
  public let cancelReason: String?
  public let cancelledBy: CrewCancelledByType?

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
    pendingParticipants: Int = 0,
    requiredParticipants: Int,
    remainingSeats: Int? = nil,
    cost: Int,
    recruitStartAt: Date? = nil,
    recruitEndAt: Date?,
    analysisTopics: [CrewAnalysisTopicType] = [],
    targetNote: String? = nil,
    propertyIds: [Int],
    propertyCount: Int? = nil,
    properties: [CrewProperty] = [],
    leader: CrewLeaderSummary? = nil,
    leaderIntro: String? = nil,
    introTemplateId: Int? = nil,
    meetingPlace: String?,
    meetingPlaceAddress: String? = nil,
    meetingPlaceLatitude: Double? = nil,
    meetingPlaceLongitude: Double? = nil,
    operationNotice: String?,
    latestNotice: CrewScheduleNotice? = nil,
    viewer: CrewScheduleViewer? = nil,
    publishedAt: Date? = nil,
    closedAt: Date? = nil,
    completedAt: Date? = nil,
    cancelledAt: Date? = nil,
    cancelReason: String? = nil,
    cancelledBy: CrewCancelledByType? = nil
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
    self.pendingParticipants = pendingParticipants
    self.requiredParticipants = requiredParticipants
    self.remainingSeats = remainingSeats ?? max(maxParticipants - currentParticipants - pendingParticipants, 0)
    self.cost = cost
    self.recruitStartAt = recruitStartAt
    self.recruitEndAt = recruitEndAt
    self.analysisTopics = analysisTopics
    self.targetNote = targetNote
    self.propertyIds = propertyIds
    self.propertyCount = propertyCount ?? propertyIds.count
    self.properties = properties
    self.leader = leader
    self.leaderIntro = leaderIntro
    self.introTemplateId = introTemplateId
    self.meetingPlace = meetingPlace
    self.meetingPlaceAddress = meetingPlaceAddress
    self.meetingPlaceLatitude = meetingPlaceLatitude
    self.meetingPlaceLongitude = meetingPlaceLongitude
    self.operationNotice = operationNotice
    self.latestNotice = latestNotice
    self.viewer = viewer
    self.publishedAt = publishedAt
    self.closedAt = closedAt
    self.completedAt = completedAt
    self.cancelledAt = cancelledAt
    self.cancelReason = cancelReason
    self.cancelledBy = cancelledBy
  }
}

//
//  SampleCrewMemberFixture.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 크루원 화면(C3 성사, C2-4 취소된 크루, C3-1 공지)의 샘플. 와이어프레임의 내용을 그대로 옮겼다.
/// 보는 사람의 신청 ID(matchId)는 크루 ID 와 같게 두어 참가 상세(fetchMatch)에서 환불 내역을 찾는다.
enum SampleCrewMemberFixture {
  /// C3 성사, 크루원 (지도와 주소 복사)
  static let successID = 9501
  /// C3 성사, 좌표가 없는 모임 장소 (주소 복사만)
  static let successNoMapID = 9502
  /// C2-4 미성사, 결제 금액과 포인트 환불
  static let failedID = 9511
  /// C2-4 크루장이 크루 취소, 취소 글 있음
  static let leaderCancelledID = 9512
  /// C2-4 내가 참가 취소, 50% 환불
  static let cancelledByMeID = 9513
  /// C2-4 결제 만료, 환불 없음
  static let paymentExpiredID = 9514
  /// C2-4 운영 사정으로 크루 취소, 포인트로 낸 참가비 환불
  static let operatorCancelledID = 9515
  /// C2-4 결제 전에 신청 취소, 환불 없음
  static let applyCancelledID = 9516
  /// C3-1 공지가 여러 페이지
  static let noticePagingID = 9597
  /// C3-1 공지 없음
  static let noticeEmptyID = 9598
  /// C3-1 볼 수 없는 크루 (403)
  static let noticeForbiddenID = 9599

  static func schedule(id: Int) -> CrewSchedule? {
    switch id {
    case successID:
      return success(id: id, latitude: 37.4812, longitude: 126.9527)
    case successNoMapID:
      return success(id: id, latitude: nil, longitude: nil)
    case failedID:
      return cancelled(id: id, status: .failed, matchStatus: .cancelledBySystem, code: .recruitFailed)
    case leaderCancelledID:
      return cancelled(
        id: id,
        status: .cancelled,
        matchStatus: .cancelledByLeader,
        code: .scheduleCancelled,
        cancelReason: "크루장 개인 사정으로 임장을 진행하기 어려워졌어요.",
        cancelledBy: .leader
      )
    case cancelledByMeID, applyCancelledID:
      return cancelled(id: id, status: .recruiting, matchStatus: .cancelledByUser, code: .user)
    case paymentExpiredID:
      return cancelled(id: id, status: .recruiting, matchStatus: .cancelledBySystem, code: .paymentExpired)
    case operatorCancelledID:
      return cancelled(id: id, status: .cancelled, matchStatus: .cancelledBySystem, code: .operatorCancelled, cancelledBy: .operator)
    default:
      return nil
    }
  }

  /// 참가 상세. 취소 기록의 환불 내역을 싣는다.
  static func match(id: Int) -> CrewMatch? {
    guard let schedule = schedule(id: id), let viewerMatch = schedule.viewer?.match else { return nil }
    return CrewMatch(
      id: id,
      crewScheduleId: schedule.id,
      crewLeaderUserId: schedule.crewLeaderUserId,
      participantCount: viewerMatch.participantCount,
      status: viewerMatch.status,
      cost: schedule.cost,
      cancelReasonCode: viewerMatch.cancelReasonCode,
      schedule: schedule,
      refund: refund(id: id)
    )
  }

  /// 크루장 공지 (최신순)
  static func notices(scheduleID: Int) -> [CrewScheduleNotice] {
    switch scheduleID {
    case noticeEmptyID:
      return []
    case noticePagingID:
      return (1...25).map { index in
        notice(
          index,
          scheduleID: scheduleID,
          content: "공지 \(26 - index)번이에요. 여러 페이지를 넘겨 보는 샘플이에요.",
          authorType: index % 3 == 0 ? .system : .leader,
          hoursAgo: index * 7
        )
      }
    default:
      return [
        notice(3, scheduleID: scheduleID, content: "모임 장소가 봉천역 3번 출구에서 2번 출구 앞으로 바뀌었어요.", authorType: .system, hoursAgo: 1),
        notice(2, scheduleID: scheduleID, content: "우천 시에도 진행해요. 우산 챙겨주세요.", authorType: .leader, hoursAgo: 26),
        notice(1, scheduleID: scheduleID, content: "임장 시간이 10:00에서 19:00으로 바뀌었어요.", authorType: .system, hoursAgo: 24 * 8)
      ]
    }
  }

  // MARK: - private method

  private static func notice(
    _ id: Int,
    scheduleID: Int,
    content: String,
    authorType: CrewNoticeAuthorType,
    hoursAgo: Int
  ) -> CrewScheduleNotice {
    let createdAt = Date().addingTimeInterval(TimeInterval(-hoursAgo * 3600))
    return CrewScheduleNotice(
      id: scheduleID * 100 + id,
      crewScheduleId: scheduleID,
      authorType: authorType,
      authorName: authorType == .leader ? SampleCrewFixture.bongcheonKing.leaderName : nil,
      content: content,
      createdAt: createdAt,
      updatedAt: createdAt
    )
  }

  private static func refund(id: Int) -> CrewMatchRefund? {
    switch id {
    case failedID:
      CrewMatchRefund(amount: 29_000, returnPoint: 1_000, rate: 100, refundedAt: SampleCrewFixture.day(-6, hour: 10))
    case leaderCancelledID:
      CrewMatchRefund(amount: 25_000, returnPoint: 0, rate: 100, refundedAt: SampleCrewFixture.day(-19, hour: 10))
    case cancelledByMeID:
      CrewMatchRefund(amount: 7_500, returnPoint: 0, rate: 50, refundedAt: SampleCrewFixture.day(-8, hour: 10))
    case operatorCancelledID:
      CrewMatchRefund(amount: 0, returnPoint: 15_000, rate: 100, refundedAt: SampleCrewFixture.day(-2, hour: 10))
    case paymentExpiredID, applyCancelledID:
      CrewMatchRefund(amount: 0, returnPoint: 0, rate: 0, refundedAt: nil)
    default:
      nil
    }
  }

  private static func viewer(id: Int, status: CrewMatchStatusType, code: CrewMatchCancelReasonCodeType? = nil) -> CrewScheduleViewer {
    SampleCrewDetailFixture.viewer(
      role: .member,
      match: CrewViewerMatch(matchId: id, status: status, participantCount: 1, paymentDueAt: nil, cancelReasonCode: code)
    )
  }

  /// C3: 봉천역 소형 아파트 퇴근길 임장 (성사, 참가 확정)
  private static func success(id: Int, latitude: Double?, longitude: Double?) -> CrewSchedule? {
    guard let base = SampleCrewFixture.publicSchedules.first(where: { $0.id == 301 }) else { return nil }
    let detail = SampleCrewDetailFixture.detail(
      base,
      id: id,
      description: "관악구 봉천동 아파트 경매 물건 2곳을 함께 둘러봐요. 매각기일이 가까운 순서로 방문하고, 단지별 시세와 주변 상권을 현장에서 같이 확인해요.",
      analysisTopics: [.commercial, .price, .school],
      properties: Array(SampleCrewDetailFixture.bongcheonProperties.prefix(2)),
      leaderIntro: "관악구, 동작구에서 7년째 실거주와 투자를 함께 하고 있는 봉천임장왕입니다. 매달 2회 경매 물건을 같이 보고 시세와 상권을 정리해 드려요.",
      meetingPlace: "봉천역 2번 출구 앞",
      operationNotice: "편한 신발, 보조배터리",
      viewer: viewer(id: id, status: .confirmed)
    )
    return copy(
      detail,
      meetingPlaceAddress: "서울 관악구 남부순환로 1822",
      latitude: latitude,
      longitude: longitude,
      latestNotice: notices(scheduleID: id).first
    )
  }

  /// C2-4: 상도동 빌라 임장 (참가비 30,000원, 성사 기준 5명)
  private static func cancelled(
    id: Int,
    status: CrewScheduleStatusType,
    matchStatus: CrewMatchStatusType,
    code: CrewMatchCancelReasonCodeType,
    cancelReason: String? = nil,
    cancelledBy: CrewCancelledByType? = nil
  ) -> CrewSchedule {
    let base = SampleCrewFixture.schedule(
      id: id,
      title: "상도동 빌라 임장",
      status: status,
      city: "동작구",
      district: "상도동",
      meetingInDays: 4,
      endHour: 12,
      capacity: 10,
      current: 3,
      cost: 30_000,
      recruitStartInDays: -14,
      deadlineInDays: -2,
      propertyCount: 2,
      leader: SampleCrewFixture.sangdoOwl
    )
    let detail = SampleCrewDetailFixture.detail(base, viewer: viewer(id: id, status: matchStatus, code: code))
    return copy(detail, requiredParticipants: 5, cancelReason: cancelReason, cancelledBy: cancelledBy)
  }

  /// 상세 샘플 빌더에 없는 값(모임 장소 좌표, 최신 공지, 취소 정보)을 더한다.
  private static func copy(
    _ base: CrewSchedule,
    requiredParticipants: Int? = nil,
    meetingPlaceAddress: String? = nil,
    latitude: Double? = nil,
    longitude: Double? = nil,
    latestNotice: CrewScheduleNotice? = nil,
    cancelReason: String? = nil,
    cancelledBy: CrewCancelledByType? = nil
  ) -> CrewSchedule {
    CrewSchedule(
      id: base.id,
      crewLeaderUserId: base.crewLeaderUserId,
      title: base.title,
      description: base.description,
      status: base.status,
      province: base.province,
      city: base.city,
      district: base.district,
      meetingStartAt: base.meetingStartAt,
      meetingEndAt: base.meetingEndAt,
      maxParticipants: base.maxParticipants,
      currentParticipants: base.currentParticipants,
      pendingParticipants: base.pendingParticipants,
      requiredParticipants: requiredParticipants ?? base.requiredParticipants,
      remainingSeats: base.remainingSeats,
      cost: base.cost,
      recruitStartAt: base.recruitStartAt,
      recruitEndAt: base.recruitEndAt,
      analysisTopics: base.analysisTopics,
      targetNote: base.targetNote,
      propertyIds: base.propertyIds,
      propertyCount: base.propertyCount,
      properties: base.properties,
      leader: base.leader,
      leaderIntro: base.leaderIntro,
      introTemplateId: base.introTemplateId,
      meetingPlace: base.meetingPlace,
      meetingPlaceAddress: meetingPlaceAddress ?? base.meetingPlaceAddress,
      meetingPlaceLatitude: latitude ?? base.meetingPlaceLatitude,
      meetingPlaceLongitude: longitude ?? base.meetingPlaceLongitude,
      operationNotice: base.operationNotice,
      latestNotice: latestNotice ?? base.latestNotice,
      viewer: base.viewer,
      publishedAt: base.publishedAt,
      closedAt: base.closedAt,
      completedAt: base.completedAt,
      cancelledAt: base.cancelledAt,
      cancelReason: cancelReason ?? base.cancelReason,
      cancelledBy: cancelledBy ?? base.cancelledBy
    )
  }
}

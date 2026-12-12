//
//  CrewMatch.swift
//  Domain
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

/// 참가 신청 한 건. 내 크루 목록, 참가 상세, 크루장의 크루원 목록이 함께 쓰며 화면에 따라 채워지는 값이 다르다.
public struct CrewMatch: Sendable, Identifiable {
  public let id: Int
  public let crewScheduleId: Int
  public let crewLeaderUserId: Int
  /// 신청 인원 (본인 포함)
  public let participantCount: Int
  public let status: CrewMatchStatusType?
  /// 참가비 합계(원)
  public let cost: Int
  public let orderId: Int?
  /// 취소 구분 (취소 건만)
  public let cancelReasonCode: CrewMatchCancelReasonCodeType?
  /// 취소 사유 글
  public let cancellationReason: String?
  /// 결제 마감 = 신청 시각 + 30분 (결제 대기일 때만)
  public let paymentDueAt: Date?
  /// 크루 요약 (내 크루 목록, 요약)
  public let schedule: CrewSchedule?
  /// 내 크루 '완료된 임장' 에서만 채워진다.
  public let isReportSubmitted: Bool
  public let isRewardGranted: Bool
  public let isReviewWritten: Bool
  public let reviewId: Int?
  public let leaderReportCount: Int
  /// 나를 뺀 크루원 보고서 수 (잠긴 것 포함)
  public let memberReportCount: Int
  /// 환불 내역 (내 크루 취소/환불)
  public let refund: CrewMatchRefund?
  /// 크루장의 크루원 목록에서만 채워진다.
  public let nickname: String?
  public let paidAt: Date?
  public let cancelledAt: Date?
  public let createdAt: Date?

  public init(
    id: Int,
    crewScheduleId: Int,
    crewLeaderUserId: Int,
    participantCount: Int,
    status: CrewMatchStatusType?,
    cost: Int = 0,
    orderId: Int? = nil,
    cancelReasonCode: CrewMatchCancelReasonCodeType? = nil,
    cancellationReason: String? = nil,
    paymentDueAt: Date? = nil,
    schedule: CrewSchedule? = nil,
    isReportSubmitted: Bool = false,
    isRewardGranted: Bool = false,
    isReviewWritten: Bool = false,
    reviewId: Int? = nil,
    leaderReportCount: Int = 0,
    memberReportCount: Int = 0,
    refund: CrewMatchRefund? = nil,
    nickname: String? = nil,
    paidAt: Date? = nil,
    cancelledAt: Date? = nil,
    createdAt: Date? = nil
  ) {
    self.id = id
    self.crewScheduleId = crewScheduleId
    self.crewLeaderUserId = crewLeaderUserId
    self.participantCount = participantCount
    self.status = status
    self.cost = cost
    self.orderId = orderId
    self.cancelReasonCode = cancelReasonCode
    self.cancellationReason = cancellationReason
    self.paymentDueAt = paymentDueAt
    self.schedule = schedule
    self.isReportSubmitted = isReportSubmitted
    self.isRewardGranted = isRewardGranted
    self.isReviewWritten = isReviewWritten
    self.reviewId = reviewId
    self.leaderReportCount = leaderReportCount
    self.memberReportCount = memberReportCount
    self.refund = refund
    self.nickname = nickname
    self.paidAt = paidAt
    self.cancelledAt = cancelledAt
    self.createdAt = createdAt
  }
}

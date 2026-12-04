//
//  CrewViewerMatch.swift
//  Domain
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

/// 크루를 보는 사람의 가장 최근 신청
public struct CrewViewerMatch: Sendable, Equatable {
  public let matchId: Int
  public let status: CrewMatchStatusType?
  public let participantCount: Int
  /// 결제 마감 (결제 대기일 때만)
  public let paymentDueAt: Date?
  /// 취소 구분 (취소 건만)
  public let cancelReasonCode: CrewMatchCancelReasonCodeType?
  
  public init(
    matchId: Int,
    status: CrewMatchStatusType?,
    participantCount: Int,
    paymentDueAt: Date?,
    cancelReasonCode: CrewMatchCancelReasonCodeType?
  ) {
    self.matchId = matchId
    self.status = status
    self.participantCount = participantCount
    self.paymentDueAt = paymentDueAt
    self.cancelReasonCode = cancelReasonCode
  }
}

//
//  CrewMatchDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

import Domain

struct CrewMatchDTO: Decodable {
  let crewMatchId: Int?
  let crewScheduleId: Int?
  let userId: Int?
  let crewLeaderUserId: Int?
  let participantCount: Int?
  let cost: Int?
  let status: String?
  let cancellationReason: String?
  let orderId: Int?
  let createdAt: String?
  let updatedAt: String?
  let cancelReasonCode: String?
  let paymentDueAt: String?
  let schedule: CrewScheduleDTO?
  let reportSubmitted: Bool?
  let rewardGranted: Bool?
  let reviewWritten: Bool?
  let reviewId: Int?
  let leaderReportCount: Int?
  let memberReportCount: Int?
  let refund: CrewMatchRefundDTO?
  let nickname: String?
  let paidAt: String?
  let cancelledAt: String?
  
  func toCrewMatch() -> CrewMatch? {
    guard let crewMatchId, let crewScheduleId else { return nil }
    return CrewMatch(
      id: crewMatchId,
      crewScheduleId: crewScheduleId,
      crewLeaderUserId: crewLeaderUserId ?? 0,
      participantCount: participantCount ?? 1,
      status: status.flatMap(CrewMatchStatusType.init(rawValue:)),
      cost: cost ?? 0,
      orderId: orderId,
      cancelReasonCode: cancelReasonCode.flatMap(CrewMatchCancelReasonCodeType.init(rawValue:)),
      cancellationReason: cancellationReason?.nilIfEmpty,
      paymentDueAt: CrewDateFormat.parseDateTime(paymentDueAt),
      schedule: schedule?.toCrewSchedule(),
      isReportSubmitted: reportSubmitted ?? false,
      isRewardGranted: rewardGranted ?? false,
      isReviewWritten: reviewWritten ?? false,
      reviewId: reviewId,
      leaderReportCount: leaderReportCount ?? 0,
      memberReportCount: memberReportCount ?? 0,
      refund: refund?.toCrewMatchRefund(),
      nickname: nickname?.nilIfEmpty,
      paidAt: CrewDateFormat.parseDateTime(paidAt),
      cancelledAt: CrewDateFormat.parseDateTime(cancelledAt),
      createdAt: CrewDateFormat.parseDateTime(createdAt)
    )
  }
}

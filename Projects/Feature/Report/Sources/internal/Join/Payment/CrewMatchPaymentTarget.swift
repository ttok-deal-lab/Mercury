//
//  CrewMatchPaymentTarget.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain
import UIComponent

/// 참가비 결제 (결제 대기인 참가 신청)
struct CrewMatchPaymentTarget: CrewPaymentTarget {
  let matchID: Int
  /// 참가 상세에 크루 요약이 없을 때 크루 상세로 제목과 임장일을 채운다.
  let scheduleID: Int
  let crewMatchUsecase: CrewMatchUsecasable
  let crewScheduleUsecase: CrewScheduleUsecasable

  func fetchSummary() async throws -> CrewPaymentSummary {
    let match = try await crewMatchUsecase.fetchMatch(id: matchID)
    var schedule = match.schedule
    if schedule == nil {
      schedule = try await crewScheduleUsecase.fetchSchedule(id: scheduleID)
    }
    // 참가비 합계가 비어 오면 1인 참가비 × 인원으로 계산한다.
    let amount = match.cost > 0 ? match.cost : (schedule?.cost ?? 0) * max(match.participantCount, 1)
    return CrewPaymentSummary(
      title: schedule?.title ?? "",
      subtitle: schedule?.meetingStartAt.map { L10n.crewPayMeetingDate(CrewFormat.detailDateTime($0)) },
      amount: amount,
      expiresAt: match.paymentDueAt,
      state: Self.state(of: match)
    )
  }

  func preparePayment(usePoint: Int) async throws -> CrewPaymentPreparation {
    try await crewMatchUsecase.preparePayment(matchId: matchID, usePoint: usePoint)
  }

  func pay(paymentNo: String?, payToken: String?, usePoint: Int?) async throws -> CrewOrder {
    try await crewMatchUsecase.pay(matchId: matchID, paymentNo: paymentNo, payToken: payToken, usePoint: usePoint)
  }

  func fetchEntryState() async throws -> CrewPaymentEntryStateType {
    Self.state(of: try await crewMatchUsecase.fetchMatch(id: matchID))
  }

  // MARK: - private method

  private static func state(of match: CrewMatch) -> CrewPaymentEntryStateType {
    switch match.status {
    case .pendingPayment:
      // 결제 대기 중에 크루가 취소되면 서버가 신청도 취소하지만, 응답이 엇갈려도 결제를 열지 않는다.
      return match.schedule?.status == .cancelled ? .crewCancelled : .payable
    case .confirmed, .completed:
      return .paid(orderID: match.orderId)
    case .cancelledBySystem:
      switch match.cancelReasonCode {
      case .paymentExpired: return .expired
      case .scheduleCancelled, .operatorCancelled, .recruitFailed: return .crewCancelled
      case .user, .userSuspended, .none: return .unavailable
      }
    case .cancelledByLeader:
      return .crewCancelled
    case .cancelledByUser, .none:
      return .unavailable
    }
  }
}

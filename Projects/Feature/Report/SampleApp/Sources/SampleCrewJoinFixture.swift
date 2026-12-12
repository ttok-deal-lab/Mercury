//
//  SampleCrewJoinFixture.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 참가 신청(B3), 결제(B4, B4-1), 참가 확정(B5), 신청과 결제 예외(B6)의 샘플
enum SampleCrewJoinFixture {
  // MARK: - B3 신청 예외를 일으키는 크루 (모집중, 미참가로 보인다)
  static let seatFullOnApplyID = 9521
  static let notRecruitingOnApplyID = 9522
  static let blockedOnApplyID = 9523
  static let duplicatedOnApplyID = 9524

  // MARK: - B4 결제에 들어오는 참가 신청 (결제 대기)
  /// 봉천동 아파트 3곳 같이 임장해요, 30,000원
  static let payNormalMatchID = 9531
  /// 사당역 주변 오피스텔 투어, 15,000원 (포인트로 전액 가능)
  static let payAllPointMatchID = 9532
  /// 들어오기 전에 결제 시간이 지남
  static let payExpiredOnEntryMatchID = 9533
  /// 승인이 402 로 실패
  static let payFailedMatchID = 9534
  /// 결제 준비 때 크루가 취소됨
  static let payCancelledMatchID = 9535
  /// 앱이 아직 붙이지 않은 PG
  static let payUnsupportedMatchID = 9536
  /// 승인 응답을 잃음 (서버는 결제됨)
  static let payLostMatchID = 9537
  /// 결제 남은 시간 6초
  static let payTimeoutMatchID = 9538

  // MARK: - B5 참가 확정의 주문
  /// 29,000원 + 1,000P, 현대카드
  static let cardOrderID = 8001
  /// 15,000P 로 전액
  static let pointOrderID = 8002

  static let pointBalance = 16_000

  static func schedule(id: Int) -> CrewSchedule? {
    guard let base = publicSchedule(102) else { return nil }
    switch id {
    case seatFullOnApplyID:
      // 남은 자리 1: 신청하는 사이 다른 사람이 가져간다.
      return SampleCrewDetailFixture.detail(base, id: id, current: 9)
    case notRecruitingOnApplyID, blockedOnApplyID, duplicatedOnApplyID:
      return SampleCrewDetailFixture.detail(base, id: id)
    default:
      return nil
    }
  }

  /// 결제 화면에 들어오는 참가 신청. 결제를 마친 신청은 참가 확정으로 돌려준다.
  static func match(id: Int, isPaid: Bool) -> CrewMatch? {
    let scheduleID: Int
    switch id {
    case payAllPointMatchID, payExpiredOnEntryMatchID, payTimeoutMatchID: scheduleID = 101
    case payNormalMatchID, payFailedMatchID, payCancelledMatchID, payUnsupportedMatchID, payLostMatchID: scheduleID = 102
    default: return nil
    }
    let dueIn: TimeInterval = id == payTimeoutMatchID ? 6 : 29 * 60 + 41
    return pendingMatch(
      id: id,
      scheduleID: scheduleID,
      participantCount: 1,
      paymentDueAt: Date().addingTimeInterval(dueIn),
      status: isPaid ? .confirmed : (id == payExpiredOnEntryMatchID ? .cancelledBySystem : .pendingPayment),
      cancelReasonCode: id == payExpiredOnEntryMatchID ? .paymentExpired : nil,
      orderId: isPaid ? 7000 + id : nil
    )
  }

  static func pendingMatch(
    id: Int,
    scheduleID: Int,
    participantCount: Int,
    paymentDueAt: Date?,
    status: CrewMatchStatusType = .pendingPayment,
    cancelReasonCode: CrewMatchCancelReasonCodeType? = nil,
    orderId: Int? = nil
  ) -> CrewMatch {
    let schedule = publicSchedule(scheduleID)
    return CrewMatch(
      id: id,
      crewScheduleId: scheduleID,
      crewLeaderUserId: schedule?.crewLeaderUserId ?? 0,
      participantCount: participantCount,
      status: status,
      cost: (schedule?.cost ?? 0) * participantCount,
      orderId: orderId,
      cancelReasonCode: cancelReasonCode,
      paymentDueAt: paymentDueAt,
      schedule: schedule
    )
  }

  /// 참가 확정(B5) 화면의 주문
  static func order(id: Int) -> CrewOrder? {
    switch id {
    case cardOrderID:
      paidOrder(id: id, matchID: payNormalMatchID, scheduleID: 102, amount: 30_000, pointAmount: 1_000)
    case pointOrderID:
      paidOrder(id: id, matchID: payAllPointMatchID, scheduleID: 101, amount: 15_000, pointAmount: 15_000)
    default:
      nil
    }
  }

  static func paidOrder(id: Int, matchID: Int, scheduleID: Int, amount: Int, pointAmount: Int) -> CrewOrder {
    let cashAmount = amount - pointAmount
    return CrewOrder(
      id: id,
      orderNo: "ORD-\(id)",
      productType: .participation,
      crewScheduleId: scheduleID,
      crewMatchId: matchID,
      reportId: nil,
      amount: amount,
      pointAmount: pointAmount,
      cashAmount: cashAmount,
      status: .paid,
      paidAt: Date(),
      paymentMethod: cashAmount > 0
        ? CrewPaymentMethod(type: .card, cardCompany: "현대카드", cardNumber: "123*", easyPayProvider: nil, label: "현대카드 (123*)")
        : nil
    )
  }

  // MARK: - private method

  private static func publicSchedule(_ id: Int) -> CrewSchedule? {
    SampleCrewFixture.publicSchedules.first { $0.id == id }
  }
}

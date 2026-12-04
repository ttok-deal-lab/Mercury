//
//  SampleCrewMatchUsecase.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 샘플앱용 CrewMatchUsecasable. 화면을 만드는 story 에서 필요한 응답을 채운다.
/// 신청과 결제는 앱이 켜져 있는 동안만 기억한다.
final class SampleCrewMatchUsecase: CrewMatchUsecasable, @unchecked Sendable {
  static let shared = SampleCrewMatchUsecase()

  /// 샘플앱에서 새로 한 신청 (신청 ID → 신청)
  private var appliedMatches: [Int: CrewMatch] = [:]
  /// 결제를 마친 신청
  private var paidMatchIDs: Set<Int> = []
  /// 결제 준비 때 고른 포인트. 결제 번호로 승인할 때는 승인 요청에 포인트가 없다.
  private var preparedPoints: [Int: Int] = [:]
  /// 승인으로 만들어진 주문
  private var orders: [Int: CrewOrder] = [:]

  func applyMatch(scheduleId: Int, participantCount: Int) async throws -> CrewMatchApplication {
    try await Task.sleep(for: .milliseconds(400))
    switch scheduleId {
    case SampleCrewJoinFixture.seatFullOnApplyID:
      throw CrewServerError(code: .crewSeatFull, statusCode: 400)
    case SampleCrewJoinFixture.notRecruitingOnApplyID:
      throw CrewServerError(code: .crewNotRecruiting, statusCode: 400)
    case SampleCrewJoinFixture.blockedOnApplyID:
      throw CrewServerError(code: .crewBlocked, statusCode: 403)
    case SampleCrewJoinFixture.duplicatedOnApplyID:
      throw CrewServerError(code: .unknown, statusCode: 409)
    default:
      break
    }
    let schedule = try await SampleCrewScheduleUsecase.shared.fetchSchedule(id: scheduleId)
    let matchID = scheduleId * 100 + appliedMatches.count + 1
    let isFree = schedule.cost == 0
    // 유료는 30분 결제 대기, 무료는 바로 확정된다.
    let match = SampleCrewJoinFixture.pendingMatch(
      id: matchID,
      scheduleID: scheduleId,
      participantCount: participantCount,
      paymentDueAt: isFree ? nil : Date().addingTimeInterval(30 * 60),
      status: isFree ? .confirmed : .pendingPayment
    )
    appliedMatches[matchID] = match
    return CrewMatchApplication(match: match, order: nil)
  }

  func fetchMatches(tab: CrewMatchTabType?, cursor: Int?) async throws -> CrewCursorPage<CrewMatch> {
    try await Task.sleep(for: .milliseconds(300))
    return CrewCursorPage(items: SampleCrewMyCrewFixture.matches(tab: tab), hasNext: false, cursor: nil)
  }

  func fetchMatchSummary() async throws -> CrewMatchSummary {
    SampleCrewMyCrewFixture.summary
  }

  func fetchMatch(id: Int) async throws -> CrewMatch {
    if let match = SampleCrewMemberFixture.match(id: id) ?? SampleCrewJoinFixture.match(id: id, isPaid: paidMatchIDs.contains(id)) {
      return match
    }
    guard let match = appliedMatches[id] else {
      throw SampleUnavailableError(function: "fetchMatch")
    }
    guard paidMatchIDs.contains(id) else { return match }
    return SampleCrewJoinFixture.pendingMatch(
      id: id,
      scheduleID: match.crewScheduleId,
      participantCount: match.participantCount,
      paymentDueAt: nil,
      status: .confirmed,
      orderId: orders.values.first { $0.crewMatchId == id }?.id
    )
  }

  func fetchRefundPreview(matchId: Int) async throws -> CrewRefundPreview {
    try await Task.sleep(for: .milliseconds(300))
    return SampleCrewCancelFixture.refundPreview(matchID: matchId)
  }

  func cancelMatch(matchId: Int, reason: CrewCancelReasonType?, note: String?) async throws -> CrewMatch {
    try await Task.sleep(for: .milliseconds(400))
    if matchId == SampleCrewCancelFixture.closedWhileCancellingMatchID {
      throw CrewServerError(code: .crewMatchNotCancellable, statusCode: 400)
    }
    return CrewMatch(id: matchId, crewScheduleId: 0, crewLeaderUserId: 0, participantCount: 1, status: .cancelledByUser, cancelReasonCode: .user)
  }

  func preparePayment(matchId: Int, usePoint: Int) async throws -> CrewPaymentPreparation {
    try await Task.sleep(for: .milliseconds(400))
    switch matchId {
    case SampleCrewJoinFixture.payCancelledMatchID:
      throw CrewServerError(code: .crewScheduleCancelled, statusCode: 409)
    case SampleCrewJoinFixture.payExpiredOnEntryMatchID:
      throw CrewServerError(code: .crewPaymentExpired, statusCode: 409)
    default:
      break
    }
    let match = try await fetchMatch(id: matchId)
    guard usePoint % 100 == 0, usePoint <= SampleCrewJoinFixture.pointBalance, usePoint <= match.cost else {
      throw CrewServerError(code: .pointInvalidAmount, statusCode: 400)
    }
    preparedPoints[matchId] = usePoint
    let cashAmount = match.cost - usePoint
    return CrewPaymentPreparation(
      paymentNo: cashAmount > 0 ? "PAY-\(matchId)" : nil,
      orderId: 7000 + matchId,
      orderNo: "ORD-\(matchId)",
      orderName: match.schedule?.title,
      amount: match.cost,
      pointAmount: usePoint,
      cashAmount: cashAmount,
      expiresAt: match.paymentDueAt,
      provider: matchId == SampleCrewJoinFixture.payUnsupportedMatchID ? "tosspayments" : "manual"
    )
  }

  func pay(matchId: Int, paymentNo: String?, payToken: String?, usePoint: Int?) async throws -> CrewOrder {
    try await Task.sleep(for: .milliseconds(400))
    if matchId == SampleCrewJoinFixture.payFailedMatchID {
      throw CrewServerError(code: .crewPaymentFailed, statusCode: 402)
    }
    let match = try await fetchMatch(id: matchId)
    let order = SampleCrewJoinFixture.paidOrder(
      id: 7000 + matchId,
      matchID: matchId,
      scheduleID: match.crewScheduleId,
      amount: match.cost,
      pointAmount: usePoint ?? preparedPoints[matchId] ?? 0
    )
    paidMatchIDs.insert(matchId)
    orders[order.id] = order
    if matchId == SampleCrewJoinFixture.payLostMatchID {
      // 서버는 승인했지만 응답이 오지 않은 경우
      throw URLError(.timedOut)
    }
    return order
  }

  /// 참가 확정(B5) 화면이 주문을 다시 받을 때 쓴다.
  func order(id: Int) -> CrewOrder? {
    orders[id] ?? SampleCrewJoinFixture.order(id: id)
  }
}

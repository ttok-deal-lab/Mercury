//
//  CrewMatchUsecasable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 참가 신청, 결제, 취소. 서버가 거절한 이유는 CrewServerError 의 code 로 온다.
public protocol CrewMatchUsecasable {
  /// 참가 신청. 유료 크루는 결제 대기(30분)로, 무료 크루는 바로 참가 확정으로 만들어진다.
  /// 실패: crewNotRecruiting, crewSeatFull, crewBlocked, 이미 신청(409)
  func applyMatch(scheduleId: Int, participantCount: Int) async throws -> CrewMatchApplication
  /// 내 크루. 탭이 없으면 전체, 최근 신청순
  func fetchMatches(tab: CrewMatchTabType?, cursor: Int?) async throws -> CrewCursorPage<CrewMatch>
  func fetchMatchSummary() async throws -> CrewMatchSummary
  func fetchMatch(id: Int) async throws -> CrewMatch
  /// 참가 취소 미리보기 (환불 예정 금액, 환불 기준)
  func fetchRefundPreview(matchId: Int) async throws -> CrewRefundPreview
  /// 참가 취소 (결제 대기면 신청 취소). 사유는 선택이고 글은 기타일 때만 300자까지 보낸다.
  /// 실패: crewMatchNotCancellable
  func cancelMatch(matchId: Int, reason: CrewCancelReasonType?, note: String?) async throws -> CrewMatch
  /// 참가비 결제 준비. 포인트는 100P 단위
  /// 실패: pointInvalidAmount, crewPaymentExpired, crewScheduleCancelled
  func preparePayment(matchId: Int, usePoint: Int) async throws -> CrewPaymentPreparation
  /// 참가비 결제 승인. 결제창을 거쳤으면 paymentNo 와 payToken 을, 포인트로 전액이면 usePoint 만 보낸다.
  /// 실패: crewPaymentFailed(402), crewPaymentExpired, crewScheduleCancelled, crewNotRecruiting, pointInvalidAmount
  func pay(matchId: Int, paymentNo: String?, payToken: String?, usePoint: Int?) async throws -> CrewOrder
}

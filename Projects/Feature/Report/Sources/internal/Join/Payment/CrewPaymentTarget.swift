//
//  CrewPaymentTarget.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 결제 화면(B4)이 결제하는 대상. 참가비와 크루장 보고서 구매(US-016)가 같은 화면을 쓰고, 대상마다 API 만 다르다.
/// 보고서 구매는 CrewOrderUsecasable(preparePayment, pay, fetchOrder)로 같은 꼴의 구현을 더한다.
protocol CrewPaymentTarget {
  /// 화면 위쪽에 보일 결제 정보와 지금 결제할 수 있는지
  func fetchSummary() async throws -> CrewPaymentSummary
  /// 결제 준비. 포인트는 100P 단위
  func preparePayment(usePoint: Int) async throws -> CrewPaymentPreparation
  /// 결제 승인. 결제창을 거쳤으면 paymentNo 와 payToken, 포인트로 전액이면 usePoint 만 보낸다.
  func pay(paymentNo: String?, payToken: String?, usePoint: Int?) async throws -> CrewOrder
  /// 승인 응답을 못 받았거나 결제 상태가 엇갈릴 때 서버의 지금 상태를 다시 본다.
  func fetchEntryState() async throws -> CrewPaymentEntryStateType
}

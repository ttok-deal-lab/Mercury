//
//  CrewOrderUsecasable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 구매 내역과 주문 결제 (크루장 보고서 구매). 참가비 결제는 CrewMatchUsecasable 을 쓴다.
public protocol CrewOrderUsecasable {
  /// 구매 내역. 상품 종류가 없으면 전체
  func fetchOrders(productType: CrewProductType?, cursor: Int?) async throws -> CrewCursorPage<CrewOrder>
  func fetchOrder(id: Int) async throws -> CrewOrder
  /// 주문 결제 준비. 포인트는 100P 단위. 실패: pointInvalidAmount
  func preparePayment(orderId: Int, usePoint: Int) async throws -> CrewPaymentPreparation
  /// 주문 결제 승인. 실패: crewPaymentFailed(402), pointInvalidAmount
  func pay(orderId: Int, paymentNo: String?, payToken: String?, usePoint: Int?) async throws -> CrewOrder
}

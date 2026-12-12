//
//  CrewReportPaymentTarget.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 크루장 보고서 구매 결제 (B4 재사용). 보고서 구매 주문으로 결제를 준비하고 승인한다.
/// 결제 기한이 없고, 포인트로 전액이면 결제 화면이 결제창 없이 바로 승인한다.
struct CrewReportPaymentTarget: CrewPaymentTarget {
  let scheduleID: Int
  let reportID: Int
  let orderID: Int
  let crewOrderUsecase: CrewOrderUsecasable
  let crewReportUsecase: CrewReportUsecasable

  func fetchSummary() async throws -> CrewPaymentSummary {
    async let order = crewOrderUsecase.fetchOrder(id: orderID)
    async let report = crewReportUsecase.fetchLeaderReport(scheduleId: scheduleID, reportId: reportID)
    let (loadedOrder, loadedReport) = try await (order, report)
    // 주문에 적힌 가격 종류가 먼저다 (주문을 만든 뒤 크루원 여부가 바뀌어도 주문 금액은 그대로).
    let isMemberPrice = loadedOrder.report?.priceType.map { $0 == .member } ?? loadedReport.isMemberPriceApplied
    return CrewPaymentSummary(
      title: loadedReport.title,
      subtitle: loadedReport.targetName,
      amount: loadedOrder.amount,
      expiresAt: nil,
      state: Self.state(of: loadedOrder),
      productType: .report(isMemberPrice: isMemberPrice)
    )
  }

  func preparePayment(usePoint: Int) async throws -> CrewPaymentPreparation {
    try await crewOrderUsecase.preparePayment(orderId: orderID, usePoint: usePoint)
  }

  func pay(paymentNo: String?, payToken: String?, usePoint: Int?) async throws -> CrewOrder {
    let order = try await crewOrderUsecase.pay(orderId: orderID, paymentNo: paymentNo, payToken: payToken, usePoint: usePoint)
    await Self.notifyPurchased(reportID: reportID)
    return order
  }

  func fetchEntryState() async throws -> CrewPaymentEntryStateType {
    let state = Self.state(of: try await crewOrderUsecase.fetchOrder(id: orderID))
    if case .paid = state {
      await Self.notifyPurchased(reportID: reportID)
    }
    return state
  }

  // MARK: - private method

  /// 화면이 받아 상태를 바꾸므로 메인 스레드에서 알린다.
  @MainActor
  private static func notifyPurchased(reportID: Int) {
    NotificationCenter.default.post(name: .crewReportDidPurchase, object: reportID)
  }

  private static func state(of order: CrewOrder) -> CrewPaymentEntryStateType {
    switch order.status {
    case .ready, .pending, .failed, .none:
      // 실패한 주문도 결제 준비부터 다시 할 수 있다.
      return .payable
    case .paid:
      return .paid(orderID: order.id)
    case .cancelled, .refunded, .partialRefunded:
      return .unavailable
    }
  }
}

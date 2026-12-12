//
//  SampleCrewOrderUsecase.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 샘플앱용 CrewOrderUsecasable. 화면을 만드는 story 에서 필요한 응답을 채운다.
final class SampleCrewOrderUsecase: CrewOrderUsecasable, @unchecked Sendable {
  static let shared = SampleCrewOrderUsecase()

  func fetchOrders(productType: CrewProductType?, cursor: Int?) async throws -> CrewCursorPage<CrewOrder> {
    let orders = SampleAccountFixture.reportOrders.filter { productType == nil || $0.productType == productType }
    return SampleAccountFixture.page(orders, cursor: cursor)
  }

  func fetchOrder(id: Int) async throws -> CrewOrder {
    guard let order = SampleCrewReportStore.shared.order(id: id) ?? SampleCrewMatchUsecase.shared.order(id: id) else {
      throw SampleUnavailableError(function: "fetchOrder")
    }
    return order
  }

  /// 보고서 구매 주문(C7 구매하기)만 결제한다.
  func preparePayment(orderId: Int, usePoint: Int) async throws -> CrewPaymentPreparation {
    try await SampleCrewReportStore.shared.preparePayment(orderID: orderId, usePoint: usePoint)
  }

  func pay(orderId: Int, paymentNo: String?, payToken: String?, usePoint: Int?) async throws -> CrewOrder {
    try await SampleCrewReportStore.shared.pay(orderID: orderId, usePoint: usePoint)
  }
}

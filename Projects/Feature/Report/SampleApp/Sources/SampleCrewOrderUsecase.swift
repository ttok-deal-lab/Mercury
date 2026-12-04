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
    guard let order = SampleCrewMatchUsecase.shared.order(id: id) else {
      throw SampleUnavailableError(function: "fetchOrder")
    }
    return order
  }

  func preparePayment(orderId: Int, usePoint: Int) async throws -> CrewPaymentPreparation {
    throw SampleUnavailableError(function: "preparePayment")
  }

  func pay(orderId: Int, paymentNo: String?, payToken: String?, usePoint: Int?) async throws -> CrewOrder {
    throw SampleUnavailableError(function: "pay")
  }
}

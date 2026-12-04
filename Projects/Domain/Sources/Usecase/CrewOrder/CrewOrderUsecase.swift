//
//  CrewOrderUsecase.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation

public final class CrewOrderUsecase: CrewOrderUsecasable {

  /// 스펙 기본값과 같은 페이지 크기
  private let pageSize = 10
  private let pointUnit = 100
  private let repository: CrewOrderRepositoriable

  public init(repository: CrewOrderRepositoriable) {
    self.repository = repository
  }

  public func fetchOrders(productType: CrewProductType?, cursor: Int?) async throws -> CrewCursorPage<CrewOrder> {
    try await repository.fetchOrders(productType: productType, cursor: cursor, size: pageSize)
  }

  public func fetchOrder(id: Int) async throws -> CrewOrder {
    try await repository.fetchOrder(id: id)
  }

  public func preparePayment(orderId: Int, usePoint: Int) async throws -> CrewPaymentPreparation {
    guard usePoint >= 0, usePoint % pointUnit == 0 else {
      throw CrewServerError(code: .pointInvalidAmount, statusCode: 400)
    }
    return try await repository.preparePayment(orderId: orderId, usePoint: usePoint)
  }

  public func pay(orderId: Int, paymentNo: String?, payToken: String?, usePoint: Int?) async throws -> CrewOrder {
    try await repository.pay(orderId: orderId, paymentNo: paymentNo, payToken: payToken, usePoint: usePoint)
  }
}

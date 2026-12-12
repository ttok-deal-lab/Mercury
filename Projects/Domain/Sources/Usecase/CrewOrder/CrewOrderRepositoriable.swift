//
//  CrewOrderRepositoriable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public protocol CrewOrderRepositoriable {
  func fetchOrders(productType: CrewProductType?, cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewOrder>
  func fetchOrder(id: Int) async throws -> CrewOrder
  func preparePayment(orderId: Int, usePoint: Int) async throws -> CrewPaymentPreparation
  func pay(orderId: Int, paymentNo: String?, payToken: String?, usePoint: Int?) async throws -> CrewOrder
}

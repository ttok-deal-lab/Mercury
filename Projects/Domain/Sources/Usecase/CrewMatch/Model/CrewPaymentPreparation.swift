//
//  CrewPaymentPreparation.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 결제 준비 결과. 이 값으로 PG 결제창을 띄우고, 결제창이 돌려준 키와 paymentNo 로 승인한다.
public struct CrewPaymentPreparation: Sendable, Equatable {
  /// 결제 번호. 포인트로 전액이면 nil
  public let paymentNo: String?
  public let orderId: Int
  public let orderNo: String?
  /// PG 결제창에 보일 주문 이름
  public let orderName: String?
  /// 주문 금액
  public let amount: Int
  /// 쓸 포인트 (결제할 때 차감)
  public let pointAmount: Int
  /// PG 로 낼 금액 = amount - pointAmount
  public let cashAmount: Int
  /// 결제 기한. 보고서 구매는 nil
  public let expiresAt: Date?
  /// PG 이름. manual 은 결제창 없이 바로 승인하는 개발용
  public let provider: String?

  /// 결제창 없이 승인만 하면 되는 개발용 게이트웨이
  public var isManualProvider: Bool {
    provider?.lowercased() == "manual"
  }

  public init(
    paymentNo: String?,
    orderId: Int,
    orderNo: String?,
    orderName: String?,
    amount: Int,
    pointAmount: Int,
    cashAmount: Int,
    expiresAt: Date?,
    provider: String?
  ) {
    self.paymentNo = paymentNo
    self.orderId = orderId
    self.orderNo = orderNo
    self.orderName = orderName
    self.amount = amount
    self.pointAmount = pointAmount
    self.cashAmount = cashAmount
    self.expiresAt = expiresAt
    self.provider = provider
  }
}

//
//  CrewReportPurchase.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루장 보고서 구매 주문. orderId 로 결제 준비, 결제 승인을 이어 간다.
public struct CrewReportPurchase: Sendable, Equatable {
  public let purchaseId: Int
  public let reportId: Int
  public let orderId: Int
  /// 보는 사람에게 적용된 가격
  public let price: Int
  public let status: CrewReportPurchaseStatusType?
  public let purchasedAt: Date?

  public init(
    purchaseId: Int,
    reportId: Int,
    orderId: Int,
    price: Int,
    status: CrewReportPurchaseStatusType?,
    purchasedAt: Date?
  ) {
    self.purchaseId = purchaseId
    self.reportId = reportId
    self.orderId = orderId
    self.price = price
    self.status = status
    self.purchasedAt = purchasedAt
  }
}

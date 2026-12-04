//
//  CrewOrder.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 주문 (참가비, 크루장 보고서 구매)
public struct CrewOrder: Sendable, Identifiable, Equatable {
  public let id: Int
  public let orderNo: String?
  public let productType: CrewProductType?
  public let crewScheduleId: Int?
  public let crewMatchId: Int?
  public let reportId: Int?
  /// 주문 금액(원)
  public let amount: Int
  /// 포인트로 낸 금액
  public let pointAmount: Int
  /// 결제수단으로 낸 금액 = amount - pointAmount
  public let cashAmount: Int
  public let status: CrewOrderStatusType?
  public let paidAt: Date?
  /// 결제수단으로 돌려받은 금액
  public let refundedAmount: Int
  /// 돌려받은 포인트
  public let refundedPointAmount: Int
  public let refundedAt: Date?
  public let refundReason: String?
  public let createdAt: Date?
  /// 보고서 구매일 때 보고서 요약
  public let report: CrewOrderReport?
  public let paymentMethod: CrewPaymentMethod?

  public init(
    id: Int,
    orderNo: String?,
    productType: CrewProductType?,
    crewScheduleId: Int?,
    crewMatchId: Int?,
    reportId: Int?,
    amount: Int,
    pointAmount: Int,
    cashAmount: Int,
    status: CrewOrderStatusType?,
    paidAt: Date?,
    refundedAmount: Int = 0,
    refundedPointAmount: Int = 0,
    refundedAt: Date? = nil,
    refundReason: String? = nil,
    createdAt: Date? = nil,
    report: CrewOrderReport? = nil,
    paymentMethod: CrewPaymentMethod? = nil
  ) {
    self.id = id
    self.orderNo = orderNo
    self.productType = productType
    self.crewScheduleId = crewScheduleId
    self.crewMatchId = crewMatchId
    self.reportId = reportId
    self.amount = amount
    self.pointAmount = pointAmount
    self.cashAmount = cashAmount
    self.status = status
    self.paidAt = paidAt
    self.refundedAmount = refundedAmount
    self.refundedPointAmount = refundedPointAmount
    self.refundedAt = refundedAt
    self.refundReason = refundReason
    self.createdAt = createdAt
    self.report = report
    self.paymentMethod = paymentMethod
  }
}

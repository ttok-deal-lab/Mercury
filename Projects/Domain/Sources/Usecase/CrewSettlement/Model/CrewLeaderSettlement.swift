//
//  CrewLeaderSettlement.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루장 월 정산. 금액은 원이고 포인트로 낸 금액을 포함한다.
public struct CrewLeaderSettlement: Sendable, Equatable {
  /// 정산(지급) 월 yyyy-MM
  public let yearMonth: String
  /// 결제 월 = 정산 월의 전달
  public let salesYearMonth: String?
  /// 정산 예정일 (정산 월 10일~15일)
  public let payoutDateFrom: Date?
  public let payoutDateTo: Date?
  /// 정산 예정 = 지급액 합
  public let expectedPayoutAmount: Int
  /// 참가비 지급액 합
  public let participationPayoutAmount: Int
  /// 보고서 판매 지급액 합
  public let reportSalesPayoutAmount: Int
  /// 결제액 합 = 결제(포인트 포함) − 환불
  public let paidAmount: Int
  public let refundedAmount: Int
  /// 수수료 합
  public let feeAmount: Int
  /// 건별 내역: 참가비 먼저, 그다음 지급액이 큰 순
  public let items: [CrewLeaderSettlementItem]

  public init(
    yearMonth: String,
    salesYearMonth: String?,
    payoutDateFrom: Date?,
    payoutDateTo: Date?,
    expectedPayoutAmount: Int,
    participationPayoutAmount: Int,
    reportSalesPayoutAmount: Int,
    paidAmount: Int,
    refundedAmount: Int,
    feeAmount: Int,
    items: [CrewLeaderSettlementItem]
  ) {
    self.yearMonth = yearMonth
    self.salesYearMonth = salesYearMonth
    self.payoutDateFrom = payoutDateFrom
    self.payoutDateTo = payoutDateTo
    self.expectedPayoutAmount = expectedPayoutAmount
    self.participationPayoutAmount = participationPayoutAmount
    self.reportSalesPayoutAmount = reportSalesPayoutAmount
    self.paidAmount = paidAmount
    self.refundedAmount = refundedAmount
    self.feeAmount = feeAmount
    self.items = items
  }
}

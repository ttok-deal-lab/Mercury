//
//  CrewLeaderSettlementItem.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 정산 건별 내역. 참가비는 크루마다, 보고서 판매는 보고서마다 묶인다.
public struct CrewLeaderSettlementItem: Sendable, Equatable {
  public let productType: CrewProductType?
  public let crewScheduleId: Int?
  /// 보고서 판매만
  public let reportId: Int?
  /// 크루 제목 또는 보고서 제목
  public let title: String
  public let orderCount: Int
  /// 결제액 = 결제(포인트 포함) − 환불
  public let paidAmount: Int
  public let refundedAmount: Int
  /// 수수료
  public let feeAmount: Int
  /// 지급액
  public let payoutAmount: Int

  public init(
    productType: CrewProductType?,
    crewScheduleId: Int?,
    reportId: Int?,
    title: String,
    orderCount: Int,
    paidAmount: Int,
    refundedAmount: Int,
    feeAmount: Int,
    payoutAmount: Int
  ) {
    self.productType = productType
    self.crewScheduleId = crewScheduleId
    self.reportId = reportId
    self.title = title
    self.orderCount = orderCount
    self.paidAmount = paidAmount
    self.refundedAmount = refundedAmount
    self.feeAmount = feeAmount
    self.payoutAmount = payoutAmount
  }
}

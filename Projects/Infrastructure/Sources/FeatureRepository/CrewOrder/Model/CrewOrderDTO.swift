//
//  CrewOrderDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewOrderDTO: Decodable {
  let orderId: Int?
  let orderNo: String?
  let userId: Int?
  let productType: String?
  let crewScheduleId: Int?
  let crewMatchId: Int?
  let reportId: Int?
  let payeeUserId: Int?
  let amount: Int?
  let platformFeeRate: Double?
  let platformFeeAmount: Int?
  let payoutAmount: Int?
  let status: String?
  let paidAt: String?
  let refundedAmount: Int?
  let pointAmount: Int?
  let refundedPointAmount: Int?
  let refundedAt: String?
  let refundReason: String?
  let createdAt: String?
  let updatedAt: String?
  let report: CrewOrderReportDTO?
  let paymentMethod: CrewPaymentMethodDTO?
  let cashAmount: Int?

  func toCrewOrder() -> CrewOrder? {
    guard let orderId else { return nil }
    let amount = amount ?? 0
    let pointAmount = pointAmount ?? 0
    return CrewOrder(
      id: orderId,
      orderNo: orderNo,
      productType: productType.flatMap(CrewProductType.init(rawValue:)),
      crewScheduleId: crewScheduleId,
      crewMatchId: crewMatchId,
      reportId: reportId,
      amount: amount,
      pointAmount: pointAmount,
      cashAmount: cashAmount ?? max(amount - pointAmount, 0),
      status: status.flatMap(CrewOrderStatusType.init(rawValue:)),
      paidAt: CrewDateFormat.parseDateTime(paidAt),
      refundedAmount: refundedAmount ?? 0,
      refundedPointAmount: refundedPointAmount ?? 0,
      refundedAt: CrewDateFormat.parseDateTime(refundedAt),
      refundReason: refundReason?.nilIfEmpty,
      createdAt: CrewDateFormat.parseDateTime(createdAt),
      report: report?.toCrewOrderReport(),
      paymentMethod: paymentMethod?.toCrewPaymentMethod()
    )
  }
}

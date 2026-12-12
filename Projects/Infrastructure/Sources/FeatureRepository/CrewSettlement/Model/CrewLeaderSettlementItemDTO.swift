//
//  CrewLeaderSettlementItemDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewLeaderSettlementItemDTO: Decodable {
  let productType: String?
  let crewScheduleId: Int?
  let reportId: Int?
  let title: String?
  let orderCount: Int?
  let paidAmount: Int?
  let refundedAmount: Int?
  let feeAmount: Int?
  let payoutAmount: Int?

  func toCrewLeaderSettlementItem() -> CrewLeaderSettlementItem {
    CrewLeaderSettlementItem(
      productType: productType.flatMap(CrewProductType.init(rawValue:)),
      crewScheduleId: crewScheduleId,
      reportId: reportId,
      title: title ?? "",
      orderCount: orderCount ?? 0,
      paidAmount: paidAmount ?? 0,
      refundedAmount: refundedAmount ?? 0,
      feeAmount: feeAmount ?? 0,
      payoutAmount: payoutAmount ?? 0
    )
  }
}

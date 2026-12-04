//
//  CrewLeaderSettlementDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewLeaderSettlementDTO: Decodable {
  let yearMonth: String?
  let salesYearMonth: String?
  let payoutDateFrom: String?
  let payoutDateTo: String?
  let expectedPayoutAmount: Int?
  let participationPayoutAmount: Int?
  let reportSalesPayoutAmount: Int?
  let paidAmount: Int?
  let refundedAmount: Int?
  let feeAmount: Int?
  let items: [CrewLeaderSettlementItemDTO]?

  func toCrewLeaderSettlement() -> CrewLeaderSettlement {
    CrewLeaderSettlement(
      yearMonth: yearMonth ?? "",
      salesYearMonth: salesYearMonth?.nilIfEmpty,
      payoutDateFrom: CrewDateFormat.parseDate(payoutDateFrom),
      payoutDateTo: CrewDateFormat.parseDate(payoutDateTo),
      expectedPayoutAmount: expectedPayoutAmount ?? 0,
      participationPayoutAmount: participationPayoutAmount ?? 0,
      reportSalesPayoutAmount: reportSalesPayoutAmount ?? 0,
      paidAmount: paidAmount ?? 0,
      refundedAmount: refundedAmount ?? 0,
      feeAmount: feeAmount ?? 0,
      items: (items ?? []).map { $0.toCrewLeaderSettlementItem() }
    )
  }
}

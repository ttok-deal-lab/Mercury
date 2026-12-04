//
//  CrewReportPurchaseDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewReportPurchaseDTO: Decodable {
  let purchaseId: Int?
  let reportId: Int?
  let userId: Int?
  let orderId: Int?
  let price: Int?
  let status: String?
  let purchasedAt: String?

  func toCrewReportPurchase() -> CrewReportPurchase? {
    guard let orderId else { return nil }
    return CrewReportPurchase(
      purchaseId: purchaseId ?? 0,
      reportId: reportId ?? 0,
      orderId: orderId,
      price: price ?? 0,
      status: status.flatMap(CrewReportPurchaseStatusType.init(rawValue:)),
      purchasedAt: CrewDateFormat.parseDateTime(purchasedAt)
    )
  }
}

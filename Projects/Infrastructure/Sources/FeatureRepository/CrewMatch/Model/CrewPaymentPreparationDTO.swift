//
//  CrewPaymentPreparationDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewPaymentPreparationDTO: Decodable {
  let paymentNo: String?
  let orderId: Int?
  let orderNo: String?
  let orderName: String?
  let amount: Int?
  let pointAmount: Int?
  let cashAmount: Int?
  let expiresAt: String?
  let provider: String?

  func toCrewPaymentPreparation() -> CrewPaymentPreparation? {
    guard let orderId else { return nil }
    let amount = amount ?? 0
    let pointAmount = pointAmount ?? 0
    return CrewPaymentPreparation(
      paymentNo: paymentNo?.nilIfEmpty,
      orderId: orderId,
      orderNo: orderNo,
      orderName: orderName,
      amount: amount,
      pointAmount: pointAmount,
      cashAmount: cashAmount ?? max(amount - pointAmount, 0),
      expiresAt: CrewDateFormat.parseDateTime(expiresAt),
      provider: provider
    )
  }
}

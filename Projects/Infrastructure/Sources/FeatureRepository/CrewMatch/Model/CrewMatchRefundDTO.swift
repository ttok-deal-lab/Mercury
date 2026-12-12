//
//  CrewMatchRefundDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewMatchRefundDTO: Decodable {
  let amount: Int?
  let returnPoint: Int?
  let rate: Int?
  let refundedAt: String?

  func toCrewMatchRefund() -> CrewMatchRefund {
    CrewMatchRefund(
      amount: amount ?? 0,
      returnPoint: returnPoint ?? 0,
      rate: rate ?? 0,
      refundedAt: CrewDateFormat.parseDateTime(refundedAt)
    )
  }
}

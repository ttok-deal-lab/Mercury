//
//  CrewRefundPreviewDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewRefundPreviewDTO: Decodable {
  let cancellable: Bool?
  let refundRate: Int?
  let refundAmount: Int?
  let feeAmount: Int?
  let paidAmount: Int?
  let usedPoint: Int?
  let returnPoint: Int?
  let policy: [CrewRefundTierDTO]?

  func toCrewRefundPreview() -> CrewRefundPreview {
    CrewRefundPreview(
      isCancellable: cancellable ?? false,
      refundRate: refundRate ?? 0,
      refundAmount: refundAmount ?? 0,
      feeAmount: feeAmount ?? 0,
      paidAmount: paidAmount ?? 0,
      usedPoint: usedPoint ?? 0,
      returnPoint: returnPoint ?? 0,
      policy: (policy ?? []).map { $0.toCrewRefundTier() }
    )
  }
}

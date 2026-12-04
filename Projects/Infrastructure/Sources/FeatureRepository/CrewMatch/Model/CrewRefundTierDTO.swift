//
//  CrewRefundTierDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewRefundTierDTO: Decodable {
  let label: String?
  let rate: Int?
  let minDaysBefore: Int?
  let maxDaysBefore: Int?
  let applied: Bool?

  func toCrewRefundTier() -> CrewRefundTier {
    CrewRefundTier(
      label: label ?? "",
      rate: rate ?? 0,
      minDaysBefore: minDaysBefore,
      maxDaysBefore: maxDaysBefore,
      isApplied: applied ?? false
    )
  }
}

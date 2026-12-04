//
//  CrewSchedulePrefillDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewSchedulePrefillDTO: Decodable {
  let propertyIds: [Int]?
  let excludedPropertyIds: [Int]?
  let title: String?
  let province: String?
  let city: String?
  let district: String?
  let earliestSalesDate: String?
  let scheduleDate: String?
  let recruitEndAt: String?
  let description: String?

  func toCrewSchedulePrefill() -> CrewSchedulePrefill {
    CrewSchedulePrefill(
      propertyIds: propertyIds ?? [],
      excludedPropertyIds: excludedPropertyIds ?? [],
      title: title?.nilIfEmpty,
      province: province?.nilIfEmpty,
      city: city?.nilIfEmpty,
      district: district?.nilIfEmpty,
      earliestSalesDate: CrewDateFormat.parseDate(earliestSalesDate),
      scheduleDate: CrewDateFormat.parseDate(scheduleDate),
      recruitEndAt: CrewDateFormat.parseDateTime(recruitEndAt),
      description: description?.nilIfEmpty
    )
  }
}

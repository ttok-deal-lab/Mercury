//
//  CrewPointEntryDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewPointEntryDTO: Decodable {
  let pointEntryId: Int?
  let type: String?
  let amount: Int?
  let title: String?
  let relatedScheduleTitle: String?
  let createdAt: String?
  let expiresAt: String?

  func toCrewPointEntry() -> CrewPointEntry? {
    guard let pointEntryId else { return nil }
    return CrewPointEntry(
      id: pointEntryId,
      type: type.flatMap(CrewPointEntryType.init(rawValue:)),
      amount: amount ?? 0,
      title: title ?? "",
      relatedScheduleTitle: relatedScheduleTitle?.nilIfEmpty,
      createdAt: CrewDateFormat.parseDateTime(createdAt),
      expiresAt: CrewDateFormat.parseDateTime(expiresAt)
    )
  }
}

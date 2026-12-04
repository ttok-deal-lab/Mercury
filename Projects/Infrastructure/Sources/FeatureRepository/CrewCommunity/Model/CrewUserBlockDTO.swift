//
//  CrewUserBlockDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewUserBlockDTO: Decodable {
  let targetUserId: Int?
  let nickname: String?
  let blockedAt: String?

  func toCrewUserBlock() -> CrewUserBlock? {
    guard let targetUserId else { return nil }
    return CrewUserBlock(
      targetUserId: targetUserId,
      nickname: nickname?.nilIfEmpty,
      blockedAt: CrewDateFormat.parseDateTime(blockedAt)
    )
  }
}

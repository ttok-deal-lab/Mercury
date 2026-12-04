//
//  CrewMatchApplicationDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewMatchApplicationDTO: Decodable {
  let match: CrewMatchDTO?
  let order: CrewOrderDTO?

  func toCrewMatchApplication() -> CrewMatchApplication? {
    guard let match = match?.toCrewMatch() else { return nil }
    return CrewMatchApplication(match: match, order: order?.toCrewOrder())
  }
}

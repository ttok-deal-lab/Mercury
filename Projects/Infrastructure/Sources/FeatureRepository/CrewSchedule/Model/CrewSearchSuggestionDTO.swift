//
//  CrewSearchSuggestionDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

import Domain

struct CrewSearchSuggestionDTO: Decodable {
  let type: String?
  let label: String?
  let province: String?
  let city: String?
  let district: String?
  let scheduleId: Int?
  let crewLeaderUserId: Int?
  
  func toCrewSearchSuggestion() -> CrewSearchSuggestion? {
    guard let type = type.flatMap(CrewSearchSuggestionType.init(rawValue:)), let label, !label.isEmpty else {
      return nil
    }
    let region = (province?.nilIfEmpty).map {
      CrewScheduleRegion(province: $0, city: city?.nilIfEmpty, district: district?.nilIfEmpty)
    }
    return CrewSearchSuggestion(
      type: type,
      label: label,
      region: region,
      scheduleId: scheduleId,
      crewLeaderUserId: crewLeaderUserId
    )
  }
}

//
//  CrewSearchSuggestionsDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

import Domain

struct CrewSearchSuggestionsDTO: Decodable {
  let regions: [CrewSearchSuggestionDTO]?
  let schedules: [CrewSearchSuggestionDTO]?
  let leaders: [CrewSearchSuggestionDTO]?
  
  func toCrewSearchSuggestions() -> CrewSearchSuggestions {
    CrewSearchSuggestions(
      regions: (regions ?? []).compactMap { $0.toCrewSearchSuggestion() },
      schedules: (schedules ?? []).compactMap { $0.toCrewSearchSuggestion() },
      leaders: (leaders ?? []).compactMap { $0.toCrewSearchSuggestion() }
    )
  }
}

//
//  CrewSearchSuggestions.swift
//  Domain
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

/// 검색 자동완성 결과 (지역, 크루, 크루장 그룹)
public struct CrewSearchSuggestions: Sendable, Equatable {
  public let regions: [CrewSearchSuggestion]
  public let schedules: [CrewSearchSuggestion]
  public let leaders: [CrewSearchSuggestion]
  
  public var isEmpty: Bool {
    regions.isEmpty && schedules.isEmpty && leaders.isEmpty
  }
  
  public init(regions: [CrewSearchSuggestion], schedules: [CrewSearchSuggestion], leaders: [CrewSearchSuggestion]) {
    self.regions = regions
    self.schedules = schedules
    self.leaders = leaders
  }
}

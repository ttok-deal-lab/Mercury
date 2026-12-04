//
//  CrewSearchSuggestion.swift
//  Domain
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

/// 검색 자동완성 항목. 종류에 따라 이동에 쓰는 값만 채워진다.
public struct CrewSearchSuggestion: Sendable, Hashable {
  public let type: CrewSearchSuggestionType
  /// 표시 이름 (지역은 '서울특별시 관악구' 꼴, 크루 제목, 크루장 이름)
  public let label: String
  public let region: CrewScheduleRegion?
  public let scheduleId: Int?
  public let crewLeaderUserId: Int?
  
  public init(
    type: CrewSearchSuggestionType,
    label: String,
    region: CrewScheduleRegion?,
    scheduleId: Int?,
    crewLeaderUserId: Int?
  ) {
    self.type = type
    self.label = label
    self.region = region
    self.scheduleId = scheduleId
    self.crewLeaderUserId = crewLeaderUserId
  }
}

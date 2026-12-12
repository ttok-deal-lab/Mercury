//
//  CrewSearchSuggestionType.swift
//  Domain
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

/// 검색 자동완성 항목 종류
public enum CrewSearchSuggestionType: String, Sendable, CaseIterable {
  /// 지역: province, city, district 로 검색
  case region = "REGION"
  /// 크루: scheduleId 상세
  case schedule = "SCHEDULE"
  /// 크루장: crewLeaderUserId 프로필
  case leader = "LEADER"
}

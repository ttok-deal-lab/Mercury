//
//  CrewScheduleOrderType.swift
//  Domain
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

/// 크루 검색 정렬 (서버 `ScheduleOrder`)
public enum CrewScheduleOrderType: String, Sendable, CaseIterable {
  /// 마감 임박순 (검색어 없을 때 기본)
  case recruitEndAsc = "RECRUIT_END_ASC"
  /// 마감 늦은순
  case recruitEndDesc = "RECRUIT_END_DESC"
  case priceAsc = "PRICE_ASC"
  case priceDesc = "PRICE_DESC"
  /// 남은 자리 많은순
  case remainingDesc = "REMAINING_DESC"
  /// 남은 자리 적은순
  case remainingAsc = "REMAINING_ASC"
  /// 정확도순 (검색어 있을 때 기본)
  case relevance = "RELEVANCE"
}

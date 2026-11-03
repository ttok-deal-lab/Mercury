//
//  CrewScheduleOrderType.swift
//  Domain
//
//  Created by 최수훈 on 10/25/26.
//

import Foundation

/// 크루 검색 정렬 (서버 `ScheduleOrder`)
public enum CrewScheduleOrderType: String, Sendable, CaseIterable {
  case recent = "RECENT"
  /// 크루장 평점순. 크루장당 1개만 오고 cursor 가 crewLeaderUserId 다.
  case rating = "RATING"
  case priceAsc = "PRICE_ASC"
  case priceDesc = "PRICE_DESC"
  case participantsDesc = "PARTICIPANTS_DESC"
  case participantsAsc = "PARTICIPANTS_ASC"
}

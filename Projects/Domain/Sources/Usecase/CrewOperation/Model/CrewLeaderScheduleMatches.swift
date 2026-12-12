//
//  CrewLeaderScheduleMatches.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루 하나의 크루원 목록 (신청순)과 상태별 사람 수
public struct CrewLeaderScheduleMatches: Sendable {
  public let matches: [CrewMatch]
  public let counts: CrewLeaderMatchCounts

  public init(matches: [CrewMatch], counts: CrewLeaderMatchCounts) {
    self.matches = matches
    self.counts = counts
  }
}

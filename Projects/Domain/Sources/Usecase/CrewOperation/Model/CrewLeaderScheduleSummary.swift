//
//  CrewLeaderScheduleSummary.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루장 센터 요약
public struct CrewLeaderScheduleSummary: Sendable {
  /// 칩별 건수
  public let tabCounts: [CrewLeaderScheduleTabType: Int]
  /// 상태별 건수 (삭제 제외)
  public let statusCounts: [CrewScheduleStatusType: Int]
  /// 운영 중인 크루 수 = 모집 중 + 성사
  public let operatingCount: Int
  /// 마감이 가장 가까운 크루
  public let closingSoon: CrewSchedule?

  public init(
    tabCounts: [CrewLeaderScheduleTabType: Int],
    statusCounts: [CrewScheduleStatusType: Int],
    operatingCount: Int,
    closingSoon: CrewSchedule?
  ) {
    self.tabCounts = tabCounts
    self.statusCounts = statusCounts
    self.operatingCount = operatingCount
    self.closingSoon = closingSoon
  }
}

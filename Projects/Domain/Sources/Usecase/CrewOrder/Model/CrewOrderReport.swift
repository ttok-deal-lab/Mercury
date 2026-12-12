//
//  CrewOrderReport.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 구매 내역의 보고서 요약. 지운 보고서도 이력으로 남는다.
public struct CrewOrderReport: Sendable, Equatable {
  public let reportId: Int
  public let crewScheduleId: Int
  public let title: String
  /// 대상 이름: 물건 이름 또는 그 밖의 임장 대상
  public let targetName: String?
  public let leaderName: String?
  public let priceType: CrewReportPriceType?

  public init(reportId: Int, crewScheduleId: Int, title: String, targetName: String?, leaderName: String?, priceType: CrewReportPriceType?) {
    self.reportId = reportId
    self.crewScheduleId = crewScheduleId
    self.title = title
    self.targetName = targetName
    self.leaderName = leaderName
    self.priceType = priceType
  }
}

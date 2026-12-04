//
//  CrewMatchSummary.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 임장크루 탭 위쪽과 내 크루 타일에 쓰는 요약
public struct CrewMatchSummary: Sendable {
  /// 진행 중 (결제 대기 + 참가 확정) 건수
  public let inProgressCount: Int
  /// 맨 앞에 보여줄 참가 한 건
  public let first: CrewMatch?
  public let completedCount: Int
  /// 내가 올린 크루원 보고서 수
  public let myReportCount: Int
  /// 내가 참가한 크루의 크루장 보고서 수
  public let leaderReportCount: Int

  public init(inProgressCount: Int, first: CrewMatch?, completedCount: Int, myReportCount: Int, leaderReportCount: Int) {
    self.inProgressCount = inProgressCount
    self.first = first
    self.completedCount = completedCount
    self.myReportCount = myReportCount
    self.leaderReportCount = leaderReportCount
  }
}

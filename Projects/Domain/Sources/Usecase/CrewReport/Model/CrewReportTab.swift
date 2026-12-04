//
//  CrewReportTab.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루 상세의 보고서 섹션. 보는 사람 권한대로 채워진다.
public struct CrewReportTab: Sendable, Equatable {
  /// 크루장 보고서 (가격, 구매 여부는 보는 사람 기준)
  public let leaderReports: [CrewLeaderReport]
  /// 볼 수 있는 크루원 보고서: 전체 공개는 누구나, 크루원만은 크루장과 보고서를 낸 크루원만
  public let memberReports: [CrewReport]
  /// 잠겨서 보이지 않는 크루원만 보고서 수
  public let lockedMemberReportCount: Int
  /// 내가 낸 크루원 보고서 (대상마다 하나)
  public let myReports: [CrewMyReport]

  public init(
    leaderReports: [CrewLeaderReport],
    memberReports: [CrewReport],
    lockedMemberReportCount: Int,
    myReports: [CrewMyReport]
  ) {
    self.leaderReports = leaderReports
    self.memberReports = memberReports
    self.lockedMemberReportCount = lockedMemberReportCount
    self.myReports = myReports
  }
}

//
//  SamplePropertyCrewFixture.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 매물 상세(A11) 임장크루 섹션 샘플. 매물 id 마다 보이는 섹션이 다르다.
/// 3001: 크루(모집중 1, 모집예정 1 → 모집예정은 섹션에서 빠져 1) + 보고서 1, 3002: 보고서만, 3003: 둘 다 없음
enum SamplePropertyCrewFixture {
  static let bothSalesID = 3001
  static let reportOnlySalesID = 3002
  static let emptySalesID = 3003

  static func schedules(salesID: Int) -> [CrewSchedule] {
    guard salesID == bothSalesID else { return [] }
    return [102, 201].compactMap { SampleCrewDetailFixture.schedule(id: $0) }
  }

  static func leaderReports(salesID: Int) -> [CrewLeaderReport] {
    guard salesID == bothSalesID || salesID == reportOnlySalesID else { return [] }
    return [report]
  }

  private static let report = CrewLeaderReport(
    id: 81,
    crewScheduleId: 98,
    scheduleTitle: "봉천 두산과 우성 아파트 비교 임장",
    crewLeaderUserId: 9,
    leaderName: "봉천임장왕",
    propertyId: bothSalesID,
    targetName: "봉천 두산아파트 104동",
    title: "실거래가 3년 비교와 적정 입찰가",
    previewText: nil,
    likeCount: 32,
    price: 19_900,
    memberPrice: 9_900,
    applicablePrice: 19_900,
    isPurchased: false,
    isLiked: false,
    createdAt: {
      var calendar = Calendar(identifier: .gregorian)
      calendar.timeZone = TimeZone(identifier: "Asia/Seoul") ?? .current
      return calendar.date(from: DateComponents(year: 2026, month: 10, day: 13, hour: 9))
    }(),
    pageCount: 12,
    previewPageCount: 3,
    fileName: nil,
    fileSize: nil,
    sales: nil
  )
}

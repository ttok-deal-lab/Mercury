//
//  AuctionRelatedCrewModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

@MainActor
@Observable
final class AuctionRelatedCrewModelData {
  // MARK: - internal property
  /// 이 물건이 대상인 모집중, 성사 크루 (기능정의서: 모집중, 성사 크루 → 크루 상세)
  private(set) var crews: [ReportCrewItem] = []
  private(set) var reports: [CrewLeaderReport] = []

  // MARK: - private property
  private let salesID: Int
  private let crewScheduleUsecase: CrewScheduleUsecasable
  private let crewReportUsecase: CrewReportUsecasable

  // MARK: - life cycle
  init(salesID: Int, crewScheduleUsecase: CrewScheduleUsecasable, crewReportUsecase: CrewReportUsecasable) {
    self.salesID = salesID
    self.crewScheduleUsecase = crewScheduleUsecase
    self.crewReportUsecase = crewReportUsecase
  }

  // MARK: - internal method

  /// 매물 상세가 보일 때마다 다시 받는다 (크루 상세에 다녀오면 남은 자리, 상태가 바뀌어 있을 수 있다).
  /// 실패하면 섹션을 비워 둔다. 매물 정보가 주인 화면이라 임장크루 쪽 오류로 팝업을 띄우지 않는다.
  func load() async {
    async let schedules = try? crewScheduleUsecase.fetchSchedules(salesId: salesID)
    async let leaderReports = try? crewReportUsecase.fetchLeaderReports(salesId: salesID)
    let now = Date()
    crews = (await schedules ?? [])
      .filter { $0.status == .recruiting || $0.status == .closed }
      .map { ReportCrewItem(schedule: $0, now: now) }
    reports = await leaderReports ?? []
  }
}

//
//  CrewLeaderCenterModelData.swift
//  Report
//
//  Created by 최수훈 on 11/2/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

@Observable
final class CrewLeaderCenterModelData {
  // MARK: - internal property
  var leaderInfo: CrewLeaderInfo?
  var schedules: [CrewSchedule] = []
  var selectedFilter: CrewLeaderCenterFilterType = .recruiting
  var isLoading: Bool = false
  var error: Error?

  var leaderName: String {
    leaderInfo?.name ?? ""
  }

  /// 예) ★ 4.8. 리뷰가 없으면 신규
  var ratingText: String {
    guard let rating = leaderInfo?.averageRating, (leaderInfo?.reviewCount ?? 0) > 0 else {
      return L10n.reportCrewListLeaderNew
    }
    return L10n.reportCrewListRating(String(format: "%.1f", rating))
  }

  var reviewCount: Int {
    leaderInfo?.reviewCount ?? 0
  }

  /// 진행 크루 = 모집중 + 성사
  var activeCount: Int {
    schedules.filter { $0.status == .recruiting || $0.status == .closed }.count
  }

  var filteredItems: [ReportCrewItem] {
    schedules
      .filter { selectedFilter.contains($0.status) }
      .map { ReportCrewItem(schedule: $0) }
  }

  /// 소개 템플릿 개수. 서버 API 가 없어(#326) DEBUG 값만 쓴다.
  var templateCountText: String? {
    #if DEBUG
    return ReportDebugOptions.shared.templateCount.map { L10n.reportLeaderCenterTemplateCount($0) }
    #else
    return nil
    #endif
  }

  /// 이번 달 정산 예정 금액. 서버 API 가 없어(#332) DEBUG 값만 쓴다. 예) 11월 예정 215,820원
  var settlementText: String? {
    #if DEBUG
    guard let amount = ReportDebugOptions.shared.expectedSettlement else { return nil }
    let month = Calendar.current.component(.month, from: Date())
    return L10n.reportLeaderCenterSettlementExpected(month, L10n.commonWon(amount.toKoreanWon))
    #else
    return nil
    #endif
  }

  // MARK: - private property
  private let crewLeaderUsecase: CrewLeaderUsecasable
  private let crewScheduleUsecase: CrewScheduleUsecasable
  /// 상태별 건수 API 가 없어(#330) 내 크루를 모두 받아 센다. 서버가 같은 커서를 계속 줘도 끝나도록 제한한다.
  private let maxPageFetch = 20

  // MARK: - life cycle
  init(crewLeaderUsecase: CrewLeaderUsecasable, crewScheduleUsecase: CrewScheduleUsecasable) {
    self.crewLeaderUsecase = crewLeaderUsecase
    self.crewScheduleUsecase = crewScheduleUsecase
  }

  // MARK: - internal method
  func onAppear() async {
    isLoading = true
    defer { isLoading = false }
    do {
      leaderInfo = try await crewLeaderUsecase.fetchMyCrewLeaderInfo()
      schedules = try await fetchAllMySchedules()
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  func count(for filter: CrewLeaderCenterFilterType) -> Int {
    schedules.filter { filter.contains($0.status) }.count
  }

  // MARK: - private method

  private func fetchAllMySchedules() async throws -> [CrewSchedule] {
    var cursor: Int?
    var result: [CrewSchedule] = []
    for _ in 0..<maxPageFetch {
      let page = try await crewScheduleUsecase.fetchMySchedules(cursor: cursor)
      result += page.items
      guard page.hasNext, let next = page.cursor, next != cursor else { break }
      cursor = next
    }
    return result
  }
}

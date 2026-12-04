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

/// 크루장 센터 (D4)
// 비동기 메서드가 메인 스레드 밖에서 상태를 바꾸면 화면 갱신이 빠질 수 있어 메인 액터에 묶는다.
@MainActor
@Observable
final class CrewLeaderCenterModelData {
  // MARK: - internal property
  var leaderInfo: CrewLeaderInfo?
  var summary: CrewLeaderScheduleSummary?
  var templateCount: Int?
  var settlement: CrewLeaderSettlement?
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
    return CrewFormat.rating(rating)
  }

  /// 진행 크루 = 모집중 + 성사 + 임장 완료 (서버 값)
  var activeCount: Int {
    leaderInfo?.crewCount ?? summary?.operatingCount ?? 0
  }

  var reviewCount: Int {
    leaderInfo?.reviewCount ?? 0
  }

  var items: [ReportCrewItem] {
    schedules.map { ReportCrewItem(schedule: $0) }
  }

  var templateCountText: String? {
    templateCount.map { L10n.reportLeaderCenterTemplateCount($0) }
  }

  /// 예) 11월 예정 322,920원
  var settlementText: String? {
    guard let settlement, let month = Int(settlement.yearMonth.suffix(2)) else { return nil }
    return L10n.reportLeaderCenterSettlementExpected(month, CrewFormat.won(settlement.expectedPayoutAmount))
  }

  // MARK: - private property
  private let crewLeaderUsecase: CrewLeaderUsecasable
  private let crewUsecases: ReportCrewUsecases
  @ObservationIgnored private var nextCursor: Int?
  @ObservationIgnored private var hasNext = false
  @ObservationIgnored private var isLoadingNextPage = false
  @ObservationIgnored private var latestRequestID = UUID()

  // MARK: - life cycle
  init(
    crewLeaderUsecase: CrewLeaderUsecasable,
    crewUsecases: ReportCrewUsecases,
    initialFilter: CrewLeaderCenterFilterType = .recruiting
  ) {
    self.crewLeaderUsecase = crewLeaderUsecase
    self.crewUsecases = crewUsecases
    self.selectedFilter = initialFilter
  }

  // MARK: - internal method

  /// 크루를 만들거나 고치고 돌아오면 건수와 목록이 바뀌어 있어 들어올 때마다 다시 받는다.
  func onAppear() async {
    isLoading = leaderInfo == nil
    defer { isLoading = false }
    do {
      leaderInfo = try await crewLeaderUsecase.fetchMyCrewLeaderInfo()
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
      return
    }
    // 요약, 템플릿 수, 정산은 없어도 화면을 보여줄 수 있어 실패해도 넘어간다.
    async let summaryTask = try? crewUsecases.operation.fetchSummary()
    async let templatesTask = try? crewUsecases.introTemplate.fetchTemplates()
    async let settlementTask = try? crewUsecases.settlement.fetchSettlement(year: nil, month: nil)
    summary = await summaryTask
    templateCount = await templatesTask?.templates.count
    settlement = await settlementTask
    await loadFirstPage()
  }

  func select(_ filter: CrewLeaderCenterFilterType) async {
    guard selectedFilter != filter else { return }
    selectedFilter = filter
    schedules = []
    await loadFirstPage()
  }

  /// 모집을 취소한 뒤: '취소' 칩으로 바꾸고 건수와 목록을 다시 받는다.
  func showCancelled() async {
    selectedFilter = .cancelled
    schedules = []
    summary = try? await crewUsecases.operation.fetchSummary()
    await loadFirstPage()
  }

  func count(for filter: CrewLeaderCenterFilterType) -> Int? {
    summary?.tabCounts[filter.tab]
  }

  func loadNextPageIfNeeded(currentItem: ReportCrewItem) async {
    guard hasNext, !isLoadingNextPage, currentItem.id == schedules.last?.id else { return }
    let requestID = latestRequestID
    isLoadingNextPage = true
    defer { isLoadingNextPage = false }
    do {
      let page = try await crewUsecases.operation.fetchMySchedules(tab: selectedFilter.tab, cursor: nextCursor)
      guard requestID == latestRequestID else { return }
      schedules += page.items
      nextCursor = page.cursor
      hasNext = page.hasNext
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  /// 작성 중 크루 삭제. 건수와 목록을 다시 받는다.
  func deleteDraft(id: Int) async {
    isLoading = true
    defer { isLoading = false }
    do {
      try await crewUsecases.operation.deleteSchedule(scheduleId: id)
      MercuryToast.shared.present(title: L10n.crewCreateDeleted, toastType: .common)
      summary = try? await crewUsecases.operation.fetchSummary()
      await loadFirstPage()
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  /// 임장 완료 크루에 올린 크루장 보고서 ID. 확인하지 못하면 등록(E7)으로 보내도록 빈 목록
  func leaderReportIDs(scheduleID: Int) async -> [Int] {
    isLoading = true
    defer { isLoading = false }
    guard let tab = try? await crewUsecases.report.fetchReportTab(scheduleId: scheduleID) else { return [] }
    return tab.leaderReports.map(\.id)
  }

  // MARK: - private method

  private func loadFirstPage() async {
    let requestID = UUID()
    latestRequestID = requestID
    do {
      let page = try await crewUsecases.operation.fetchMySchedules(tab: selectedFilter.tab, cursor: nil)
      guard requestID == latestRequestID else { return }
      schedules = page.items
      nextCursor = page.cursor
      hasNext = page.hasNext
    } catch {
      guard requestID == latestRequestID else { return }
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }
}

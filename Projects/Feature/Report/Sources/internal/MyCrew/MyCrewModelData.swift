//
//  MyCrewModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain

// 비동기 응답이 화면 상태를 메인 밖에서 동시에 바꾸지 않게 메인 액터에서 갱신한다.
@Observable
@MainActor
final class MyCrewModelData {
  // MARK: - internal property
  var summary: CrewMatchSummary?
  var selectedTab: MyCrewTabType = .joined
  var selectedChip: MyCrewChipType
  var items: [MyCrewCardItem] = []
  var isLoading = false
  /// 고른 칩의 첫 페이지를 받은 뒤에만 빈 문구를 보여준다.
  var hasLoadedItems = false
  /// 올린 보고서 (C2-5), 최신순
  var myReports: [CrewReport] = []
  var hasLoadedMyReports = false
  /// 참가한 크루의 크루장 보고서 (C2-6), 최신순
  var leaderReports: [CrewLeaderReport] = []
  var hasLoadedLeaderReports = false
  var error: Error?

  // MARK: - private property
  private let crewMatchUsecase: CrewMatchUsecasable
  private let crewReportUsecase: CrewReportUsecasable
  @ObservationIgnored private var myReportsCursor: Int?
  @ObservationIgnored private var myReportsHasNext = false
  @ObservationIgnored private var leaderReportsCursor: Int?
  @ObservationIgnored private var leaderReportsHasNext = false
  @ObservationIgnored private var isFetchingReports = false
  @ObservationIgnored private var nextCursor: Int?
  @ObservationIgnored private var hasNext = false
  @ObservationIgnored private var isFetchingNext = false

  // MARK: - life cycle
  init(initialChip: MyCrewChipType, crewMatchUsecase: CrewMatchUsecasable, crewReportUsecase: CrewReportUsecasable) {
    self.crewReportUsecase = crewReportUsecase
    self.selectedChip = initialChip
    self.crewMatchUsecase = crewMatchUsecase
  }

  // MARK: - internal method

  /// 결제, 취소, 리뷰를 하고 돌아오면 카드 상태가 바뀌어 있어 들어올 때마다 다시 받는다.
  func onAppear() async {
    await reload(showsLoading: summary == nil)
  }

  func refresh() async {
    await reload(showsLoading: false)
  }

  func select(_ chip: MyCrewChipType) async {
    guard chip != selectedChip else { return }
    switchChip(to: chip)
    await reloadItems(showsLoading: true)
  }

  /// 올린 보고서, 크루장 보고서 탭은 처음 고를 때 받는다.
  func select(_ tab: MyCrewTabType) async {
    selectedTab = tab
    switch tab {
    case .joined:
      break
    case .myReport:
      if !hasLoadedMyReports { await reloadMyReports() }
    case .leaderReport:
      if !hasLoadedLeaderReports { await reloadLeaderReports() }
    }
  }

  /// 크루당 첫 보고서만 제출 리워드(2,000P)를 받아, 크루마다 가장 먼저 낸 보고서에 적립을 적는다.
  var rewardedReportIDs: Set<Int> {
    let firstByCrew = Dictionary(grouping: myReports, by: \.crewScheduleId).compactMapValues { reports in
      reports.min { ($0.createdAt ?? .distantFuture) < ($1.createdAt ?? .distantFuture) }?.id
    }
    return Set(firstByCrew.values)
  }

  func loadMoreMyReportsIfNeeded(current report: CrewReport) async {
    guard myReportsHasNext, !isFetchingReports, report.id == myReports.last?.id else { return }
    isFetchingReports = true
    defer { isFetchingReports = false }
    do {
      let page = try await crewReportUsecase.fetchMyMemberReports(cursor: myReportsCursor)
      let knownIDs = Set(myReports.map(\.id))
      myReports += page.items.filter { !knownIDs.contains($0.id) }
      myReportsHasNext = page.hasNext && page.cursor != nil
      myReportsCursor = page.cursor
    } catch {
      handle(error)
    }
  }

  func loadMoreLeaderReportsIfNeeded(current report: CrewLeaderReport) async {
    guard leaderReportsHasNext, !isFetchingReports, report.id == leaderReports.last?.id else { return }
    isFetchingReports = true
    defer { isFetchingReports = false }
    do {
      let page = try await crewReportUsecase.fetchJoinedLeaderReports(cursor: leaderReportsCursor)
      let knownIDs = Set(leaderReports.map(\.id))
      leaderReports += page.items.filter { !knownIDs.contains($0.id) }
      leaderReportsHasNext = page.hasNext && page.cursor != nil
      leaderReportsCursor = page.cursor
    } catch {
      handle(error)
    }
  }

  /// 완료 카드의 '크루장 보고서': 그 크루의 크루장 보고서가 하나면 그 보고서를 돌려준다 (여럿이거나 못 받으면 nil).
  func singleLeaderReport(scheduleID: Int) async -> CrewLeaderReport? {
    isLoading = true
    defer { isLoading = false }
    guard let reports = try? await crewReportUsecase.fetchReportTab(scheduleId: scheduleID).leaderReports, reports.count == 1 else {
      return nil
    }
    return reports.first
  }

  /// 타일을 누르면 그 탭으로 간다. 완료된 임장은 참여한 크루 탭의 완료된 임장 칩이다.
  func openCompleted() async {
    selectedTab = .joined
    await select(.completed)
  }

  /// 참가나 신청을 취소하고 돌아오면 취소/환불 칩을 보여준다.
  func showCancelRecords() async {
    selectedTab = .joined
    switchChip(to: .cancelled)
    await reload(showsLoading: false)
  }

  func loadMoreIfNeeded(current item: MyCrewCardItem) async {
    guard hasNext, !isFetchingNext, item.id == items.last?.id else { return }
    isFetchingNext = true
    defer { isFetchingNext = false }
    let chip = selectedChip
    do {
      let page = try await crewMatchUsecase.fetchMatches(tab: chip.matchTab, cursor: nextCursor)
      // 그 사이 다른 칩을 골랐으면 버린다.
      guard chip == selectedChip else { return }
      let knownIDs = Set(items.map(\.id))
      items += page.items.filter { !knownIDs.contains($0.id) }.map(MyCrewCardItem.init)
      apply(page)
    } catch {
      handle(error)
    }
  }

  /// 결제 대기 신청을 취소한다 (C4-2). 결제 전이라 환불이 없고 사유도 보내지 않는다.
  func cancelApply(_ item: MyCrewCardItem) async -> CrewCancelJoinEventType? {
    isLoading = true
    defer { isLoading = false }
    do {
      _ = try await crewMatchUsecase.cancelMatch(matchId: item.match.id, reason: nil, note: nil)
      return .cancelled
    } catch let serverError as CrewServerError where serverError.code == .crewMatchNotCancellable {
      return .notCancellable
    } catch {
      handle(error)
      return nil
    }
  }

  // MARK: - private method

  /// 다른 칩의 카드가 잠깐 보이지 않게 목록을 비우고 바꾼다.
  private func switchChip(to chip: MyCrewChipType) {
    guard chip != selectedChip else { return }
    selectedChip = chip
    items = []
    hasLoadedItems = false
    hasNext = false
    nextCursor = nil
  }

  private func reload(showsLoading: Bool) async {
    async let summaryTask: Void = reloadSummary()
    async let itemsTask: Void = reloadItems(showsLoading: showsLoading)
    _ = await (summaryTask, itemsTask)
    // 보고서 탭을 보고 있으면 그 목록도 새로 받는다 (보고서를 내거나 사고 돌아온 경우).
    switch selectedTab {
    case .joined: break
    case .myReport: await reloadMyReports()
    case .leaderReport: await reloadLeaderReports()
    }
  }

  private func reloadMyReports() async {
    do {
      let page = try await crewReportUsecase.fetchMyMemberReports(cursor: nil)
      myReports = page.items
      myReportsHasNext = page.hasNext && page.cursor != nil
      myReportsCursor = page.cursor
      hasLoadedMyReports = true
    } catch {
      handle(error)
    }
  }

  private func reloadLeaderReports() async {
    do {
      let page = try await crewReportUsecase.fetchJoinedLeaderReports(cursor: nil)
      leaderReports = page.items
      leaderReportsHasNext = page.hasNext && page.cursor != nil
      leaderReportsCursor = page.cursor
      hasLoadedLeaderReports = true
    } catch {
      handle(error)
    }
  }

  /// 타일 수는 실패해도 목록은 보여줄 수 있어 오류 팝업을 띄우지 않는다.
  private func reloadSummary() async {
    if let summary = try? await crewMatchUsecase.fetchMatchSummary() {
      self.summary = summary
    }
  }

  private func reloadItems(showsLoading: Bool) async {
    if showsLoading { isLoading = true }
    defer { if showsLoading { isLoading = false } }
    let chip = selectedChip
    do {
      let page = try await crewMatchUsecase.fetchMatches(tab: chip.matchTab, cursor: nil)
      guard chip == selectedChip else { return }
      items = page.items.map(MyCrewCardItem.init)
      apply(page)
      hasLoadedItems = true
    } catch {
      handle(error)
    }
  }

  private func apply(_ page: CrewCursorPage<CrewMatch>) {
    hasNext = page.hasNext && page.cursor != nil
    nextCursor = page.cursor
  }

  private func handle(_ error: Error) {
    if error is CancellationError { return }
    if let urlError = error as? URLError, urlError.code == .cancelled { return }
    self.error = error.toMercuryError() ?? MercuryError(.unknown)
  }
}

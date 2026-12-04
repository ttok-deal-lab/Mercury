//
//  ReportModelData.swift
//  Report
//
//  Created by 송하민 on 4/13/25.
//

import SwiftUI
import Combine

import AppFoundation
import Domain
import UIComponent

@Observable
final class ReportModelData {
  // MARK: - internal property
  var crewList: [ReportCrewItem] = []
  /// 조건에 맞는 전체 크루 수. 서버가 첫 페이지에만 준다.
  var totalCount: Int?
  var selectedSort: ReportCrewSortType = .deadlineAsc
  /// 모집예정 칩. 켜면 모집 시작 전 크루도 함께 본다.
  var isUpcomingIncluded: Bool = false
  /// 목록에 적용된 참가비. nil 이면 전체.
  var feeRange: ReportCrewFeeRange?
  /// 목록에 적용된 임장일 기간. nil 이면 전체.
  var visitDateRange: ReportCrewDateRange?
  /// 한 주를 일요일부터 센다 (임장일 달력 · 이번 주 계산).
  let calendar: Calendar = {
    var calendar = Calendar.current
    calendar.firstWeekday = 1
    return calendar
  }()
  /// 목록에 적용된 지역
  var regionSelections: [ReportCrewRegionSelection] = []
  /// 지역 시트에서 고르는 중인 값. 적용을 눌러야 regionSelections 로 넘어간다.
  var regionDraft: [ReportCrewRegionSelection] = []
  /// 지역 시트 왼쪽에서 보고 있는 시·도. nil 이면 전국.
  var focusedRegionID: String?
  var regions: [Region] = []
  /// 서버 크루장 상태. 신청 이력이 없으면 nil.
  var crewLeaderStatus: CrewLeaderStatusType?
  /// 운영팀이 거절·휴면·정지 처리할 때 남긴 사유.
  var crewLeaderStatusReason: String?
  var isLoading: Bool = false
  var error: Error?

  var bannerType: ReportCrewLeaderBannerType {
    ReportCrewLeaderBannerType(status: crewLeaderStatus, reason: crewLeaderStatusReason)
  }

  var isEmpty: Bool {
    crewList.isEmpty && !isLoading
  }

  /// 같은 종류 나열은 쉼표 (v3 문구 규칙). 시트 값에는 쉼표를 넣을 수 없어 코드에서 잇는다.
  var listTitle: String {
    guard isUpcomingIncluded else { return L10n.reportCrewStatusRecruiting }
    return [L10n.reportCrewStatusRecruiting, L10n.reportCrewListUpcoming].joined(separator: ", ")
  }

  /// 필터 시트 하단 버튼. 시트에서 고르는 중인 조건의 건수를 알면 'n개 크루 보기'
  var applyTitle: String {
    previewCount.map { L10n.reportCrewListApplyCount($0) } ?? L10n.reportCrewListApply
  }

  /// 예) 관악구 · 관악구 외 1
  var feeChipTitle: String? {
    feeRange?.title
  }

  var visitDateChipTitle: String? {
    visitDateRange?.title(calendar: calendar)
  }

  var regionChipTitle: String? {
    guard let first = regionSelections.first else { return nil }
    guard regionSelections.count > 1 else { return first.shortName }
    return L10n.reportCrewListRegionMore(first.shortName, regionSelections.count - 1)
  }

  // MARK: - private property
  private let crewLeaderUsecase: CrewLeaderUsecasable
  private let crewScheduleUsecase: CrewScheduleUsecasable
  private let auctionSearchFilterUsecase: AuctionSearchFilterUsecasable
  private var nextCursor: Int?
  private var hasNext: Bool = false
  private var isLoadingNextPage: Bool = false
  /// 필터 시트에서 고르는 중인 조건의 크루 수. 아직 모르면 nil
  private var previewCount: Int?
  private var previewTask: Task<Void, Never>?
  /// 마지막으로 시작한 목록 요청. 필터를 빨리 바꾸거나 화면 진입 로드와 겹치면 늦게 온 이전 응답을 버린다.
  private var latestRequestID = UUID()

  private var searchCondition: CrewScheduleSearchCondition {
    var condition = filterCondition(regions: regionSelections, fee: feeRange, visitDate: visitDateRange)
    condition.order = selectedSort.serverOrder
    return condition
  }

  // MARK: - life cycle
  init(
    crewLeaderUsecase: CrewLeaderUsecasable,
    crewScheduleUsecase: CrewScheduleUsecasable,
    auctionSearchFilterUsecase: AuctionSearchFilterUsecasable
  ) {
    self.crewLeaderUsecase = crewLeaderUsecase
    self.crewScheduleUsecase = crewScheduleUsecase
    self.auctionSearchFilterUsecase = auctionSearchFilterUsecase
  }

  // MARK: - internal method
  func onAppear() async {
    isLoading = true
    defer { isLoading = false }
    await loadCrewLeaderStatus()
    await loadRegions()
    await loadFirstPage()
  }

  func toggleUpcoming() async {
    isUpcomingIncluded.toggle()
    await reload()
  }

  /// 당겨서 새로고침. 남은 자리는 실시간으로 오지 않아 이때와 화면 진입 때 갱신된다.
  func refresh() async {
    await loadCrewLeaderStatus()
    await loadFirstPage()
  }

  func selectSort(_ sort: ReportCrewSortType) async {
    guard selectedSort != sort else { return }
    selectedSort = sort
    await reload()
  }

  /// 지역 시트를 열 때 적용된 값으로 초안을 맞춘다.
  func beginRegionEdit() {
    regionDraft = regionSelections
    focusedRegionID = regionSelections.first?.provinceID ?? regions.first?.id
    previewRegionDraft()
  }

  func focusRegion(id: String?) {
    focusedRegionID = id
    // 전국은 지역 조건을 모두 푸는 것과 같다.
    if id == nil {
      regionDraft = []
      previewRegionDraft()
    }
  }

  /// 시·도 전체와 그 시·도의 시·군·구는 함께 고를 수 없다.
  func toggleRegion(_ selection: ReportCrewRegionSelection) {
    if let index = regionDraft.firstIndex(of: selection) {
      regionDraft.remove(at: index)
      previewRegionDraft()
      return
    }
    regionDraft.removeAll { other in
      guard other.provinceID == selection.provinceID else { return false }
      return selection.districtID == nil || other.districtID == nil
    }
    regionDraft.append(selection)
    previewRegionDraft()
  }

  func resetRegionDraft() {
    regionDraft = []
    previewRegionDraft()
  }

  // MARK: - 필터 시트 건수

  /// 지역 시트에서 고르는 중인 값으로 건수를 다시 센다.
  func previewRegionDraft() {
    preview(filterCondition(regions: regionDraft, fee: feeRange, visitDate: visitDateRange))
  }

  func previewFee(_ range: ReportCrewFeeRange) {
    preview(filterCondition(regions: regionSelections, fee: range.isAll ? nil : range, visitDate: visitDateRange))
  }

  func previewVisitDate(_ range: ReportCrewDateRange?) {
    preview(filterCondition(regions: regionSelections, fee: feeRange, visitDate: range))
  }

  func applyRegion() async {
    guard regionSelections != regionDraft else { return }
    regionSelections = regionDraft
    await reload()
  }

  /// 전체 범위는 조건 없음과 같아 nil 로 둔다.
  func applyFee(_ range: ReportCrewFeeRange) async {
    let range = range.isAll ? nil : range
    guard feeRange != range else { return }
    feeRange = range
    await reload()
  }

  func applyVisitDate(_ range: ReportCrewDateRange?) async {
    guard visitDateRange != range else { return }
    visitDateRange = range
    await reload()
  }

  /// 마지막 항목이 보이면 다음 커서 페이지를 붙인다.
  func loadNextPageIfNeeded(currentItem: ReportCrewItem) async {
    guard hasNext, !isLoadingNextPage, currentItem.id == crewList.last?.id else { return }
    let requestID = latestRequestID
    isLoadingNextPage = true
    defer { isLoadingNextPage = false }
    do {
      let page = try await crewScheduleUsecase.searchSchedules(condition: searchCondition, cursor: nextCursor)
      guard requestID == latestRequestID else { return }
      apply(page, append: true)
    } catch {
      guard requestID == latestRequestID, !Self.isCancellation(error) else { return }
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  // MARK: - private method

  private func reload() async {
    isLoading = true
    defer { isLoading = false }
    await loadFirstPage()
  }

  private func loadFirstPage() async {
    let requestID = UUID()
    latestRequestID = requestID
    do {
      let page = try await crewScheduleUsecase.searchSchedules(condition: searchCondition, cursor: nil)
      guard requestID == latestRequestID else { return }
      apply(page, append: false)
    } catch {
      // 화면을 떠나 .task 가 취소된 경우는 실패가 아니라 목록을 지우거나 alert 를 띄우지 않는다.
      guard requestID == latestRequestID, !Self.isCancellation(error) else { return }
      crewList = []
      totalCount = nil
      hasNext = false
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  private func apply(_ page: CrewCursorPage<CrewSchedule>, append: Bool) {
    let items = page.items.map { ReportCrewItem(schedule: $0) }
    crewList = append ? crewList + items : items
    nextCursor = page.cursor
    hasNext = page.hasNext
    if !append {
      totalCount = page.totalCount
    }
  }

  private func filterCondition(
    regions: [ReportCrewRegionSelection],
    fee: ReportCrewFeeRange?,
    visitDate: ReportCrewDateRange?
  ) -> CrewScheduleSearchCondition {
    CrewScheduleSearchCondition(
      regions: regions.map { CrewScheduleRegion(province: $0.provinceName, city: $0.districtName) },
      fromDate: visitDate?.start,
      toDate: visitDate?.end,
      minPrice: fee?.minPrice,
      maxPrice: fee?.maxPrice,
      includeUpcoming: isUpcomingIncluded
    )
  }

  /// 슬라이더를 끄는 동안 요청이 몰리지 않게 잠깐 기다렸다가 마지막 조건만 센다.
  private func preview(_ condition: CrewScheduleSearchCondition) {
    previewTask?.cancel()
    previewCount = nil
    previewTask = Task { @MainActor [weak self] in
      try? await Task.sleep(for: .milliseconds(250))
      guard !Task.isCancelled, let self else { return }
      let count = try? await self.crewScheduleUsecase.countSchedules(condition: condition)
      guard !Task.isCancelled else { return }
      self.previewCount = count
    }
  }

  private static func isCancellation(_ error: Error) -> Bool {
    if error is CancellationError { return true }
    if let urlError = error as? URLError, urlError.code == .cancelled { return true }
    return false
  }

  /// 배너 분기용 조회. 실패해도 탭 진입마다 alert 를 띄우지 않도록 비크루장으로 두고 로그만 남긴다.
  private func loadCrewLeaderStatus() async {
    do {
      let info = try await crewLeaderUsecase.fetchMyCrewLeaderInfo()
      crewLeaderStatus = info?.status
      crewLeaderStatusReason = info?.statusReason
    } catch {
      crewLeaderStatus = nil
      crewLeaderStatusReason = nil
      Log.debug("크루장 정보 조회 실패: \(error)")
    }
  }

  /// 지역 시트용. 실패해도 목록은 보여주고, 시트는 전국만 고를 수 있게 둔다.
  private func loadRegions() async {
    guard regions.isEmpty else { return }
    do {
      regions = try await auctionSearchFilterUsecase.fetchAuctionSearchFilters().regions
    } catch {
      Log.debug("지역 목록 조회 실패: \(error)")
    }
  }
}

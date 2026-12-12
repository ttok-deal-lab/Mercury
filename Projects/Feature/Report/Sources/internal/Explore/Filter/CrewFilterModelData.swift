//
//  CrewFilterModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

/// 크루 목록과 검색 결과가 함께 쓰는 필터, 정렬 상태.
/// 적용된 조건이 바뀌면 onChange 로 화면에 알려 목록을 다시 받게 한다.
@Observable
final class CrewFilterModelData {
  // MARK: - internal property
  /// 모집예정 칩. 켜면 모집 시작 전 크루도 함께 본다.
  var isUpcomingIncluded = false
  /// 적용된 지역
  var regionSelections: [ReportCrewRegionSelection] = []
  /// 지역 시트에서 고르는 중인 값. 적용을 눌러야 regionSelections 로 넘어간다.
  var regionDraft: [ReportCrewRegionSelection] = []
  /// 지역 시트 왼쪽에서 보고 있는 시·도. nil 이면 전국.
  var focusedRegionID: String?
  var regions: [Region] = []
  /// 적용된 참가비. nil 이면 전체.
  var feeRange: ReportCrewFeeRange?
  /// 적용된 임장일 기간. nil 이면 전체.
  var visitDateRange: ReportCrewDateRange?
  var selectedSort: ReportCrewSortType
  var activeSheet: CrewFilterSheetType?
  let sortOptions: [ReportCrewSortType]
  /// 한 주를 일요일부터 센다 (임장일 달력, 이번 주 계산).
  let calendar = CrewFormat.calendar

  /// 적용된 조건이 바뀌어 목록을 다시 받아야 할 때 불린다.
  @ObservationIgnored var onChange: (() async -> Void)?
  /// 검색어처럼 화면이 필터에 더하는 조건
  @ObservationIgnored var baseCondition: () -> CrewScheduleSearchCondition = { CrewScheduleSearchCondition() }

  var hasActiveFilter: Bool {
    isUpcomingIncluded || !regionSelections.isEmpty || feeRange != nil || visitDateRange != nil
  }

  /// 목록을 받을 때 쓰는 조건 (화면 조건 + 필터 + 정렬)
  var condition: CrewScheduleSearchCondition {
    var condition = filterCondition(regions: regionSelections, fee: feeRange, visitDate: visitDateRange)
    condition.order = selectedSort.serverOrder
    return condition
  }

  /// 필터 시트 하단 버튼. 시트에서 고르는 중인 조건의 건수를 알면 'n개 크루 보기'
  var applyTitle: String {
    previewCount.map { L10n.reportCrewListApplyCount($0) } ?? L10n.reportCrewListApply
  }

  var feeChipTitle: String? {
    feeRange?.title
  }

  var visitDateChipTitle: String? {
    visitDateRange?.title(calendar: calendar)
  }

  /// 예) 관악구, 여러 곳이면 관악구 외 1
  var regionChipTitle: String? {
    guard let first = regionSelections.first else { return nil }
    guard regionSelections.count > 1 else { return first.shortName }
    return L10n.reportCrewListRegionMore(first.shortName, regionSelections.count - 1)
  }

  // MARK: - private property
  private let crewScheduleUsecase: CrewScheduleUsecasable
  private let auctionSearchFilterUsecase: AuctionSearchFilterUsecasable
  /// 필터 시트에서 고르는 중인 조건의 크루 수. 아직 모르면 nil
  private var previewCount: Int?
  @ObservationIgnored private var previewTask: Task<Void, Never>?

  // MARK: - life cycle
  init(
    crewScheduleUsecase: CrewScheduleUsecasable,
    auctionSearchFilterUsecase: AuctionSearchFilterUsecasable,
    defaultSort: ReportCrewSortType,
    sortOptions: [ReportCrewSortType]
  ) {
    self.crewScheduleUsecase = crewScheduleUsecase
    self.auctionSearchFilterUsecase = auctionSearchFilterUsecase
    self.selectedSort = defaultSort
    self.sortOptions = sortOptions
  }

  // MARK: - internal method

  /// 지역 시트용. 실패해도 목록은 보여주고, 시트는 전국만 고를 수 있게 둔다.
  func loadRegions() async {
    guard regions.isEmpty else { return }
    do {
      regions = try await auctionSearchFilterUsecase.fetchAuctionSearchFilters().regions
    } catch {
      Log.debug("지역 목록 조회 실패: \(error)")
    }
  }

  func toggleUpcoming() async {
    isUpcomingIncluded.toggle()
    await onChange?()
  }

  func selectSort(_ sort: ReportCrewSortType) async {
    guard selectedSort != sort else { return }
    selectedSort = sort
    await onChange?()
  }

  /// 지역 시트를 열 때 적용된 값으로 초안을 맞춘다.
  func beginRegionEdit() {
    regionDraft = regionSelections
    focusedRegionID = regionSelections.first?.provinceID ?? regions.first?.id
    previewRegionDraft()
    activeSheet = .region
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
    } else {
      regionDraft.removeAll { other in
        guard other.provinceID == selection.provinceID else { return false }
        return selection.districtID == nil || other.districtID == nil
      }
      regionDraft.append(selection)
    }
    previewRegionDraft()
  }

  func resetRegionDraft() {
    regionDraft = []
    previewRegionDraft()
  }

  func applyRegion() async {
    guard regionSelections != regionDraft else { return }
    regionSelections = regionDraft
    await onChange?()
  }

  /// 전체 범위는 조건 없음과 같아 nil 로 둔다.
  func applyFee(_ range: ReportCrewFeeRange) async {
    let range = range.isAll ? nil : range
    guard feeRange != range else { return }
    feeRange = range
    await onChange?()
  }

  func applyVisitDate(_ range: ReportCrewDateRange?) async {
    guard visitDateRange != range else { return }
    visitDateRange = range
    await onChange?()
  }

  // MARK: - 필터 시트 건수

  func previewRegionDraft() {
    preview(filterCondition(regions: regionDraft, fee: feeRange, visitDate: visitDateRange))
  }

  func previewFee(_ range: ReportCrewFeeRange) {
    preview(filterCondition(regions: regionSelections, fee: range.isAll ? nil : range, visitDate: visitDateRange))
  }

  func previewVisitDate(_ range: ReportCrewDateRange?) {
    preview(filterCondition(regions: regionSelections, fee: feeRange, visitDate: range))
  }

  // MARK: - private method

  private func filterCondition(
    regions: [ReportCrewRegionSelection],
    fee: ReportCrewFeeRange?,
    visitDate: ReportCrewDateRange?
  ) -> CrewScheduleSearchCondition {
    var condition = baseCondition()
    condition.regions += regions.map { CrewScheduleRegion(province: $0.provinceName, city: $0.districtName) }
    condition.fromDate = visitDate?.start
    condition.toDate = visitDate?.end
    condition.minPrice = fee?.minPrice
    condition.maxPrice = fee?.maxPrice
    condition.includeUpcoming = isUpcomingIncluded
    return condition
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
}

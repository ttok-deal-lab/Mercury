//
//  CrewSearchModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

@Observable
final class CrewSearchModelData {
  // MARK: - internal property
  /// 입력 칸의 글자
  var query = ""
  var phase: CrewSearchPhaseType = .bridge
  var recentKeywords: [String] = []
  var suggestions = CrewSearchSuggestions(regions: [], schedules: [], leaders: [])
  var results: [ReportCrewItem] = []
  /// 조건에 맞는 전체 크루 수. 서버가 첫 페이지에만 준다.
  var totalCount: Int?
  var isLoading = false
  var error: Error?
  /// 결과 화면의 필터 칩, 정렬, 시트 상태
  let filter: CrewFilterModelData

  var isResultEmpty: Bool {
    phase == .result && results.isEmpty && !isLoading
  }

  /// 필터를 걸지 않았는데도 결과가 없다 (A10). 필터 때문에 0건인 것과 구분한다.
  var isNoResult: Bool {
    isResultEmpty && !filter.hasActiveFilter
  }

  /// 자동완성에서 일치 부분을 강조할 검색어
  var highlightKeyword: String {
    query.trimmingCharacters(in: .whitespacesAndNewlines)
  }

  // MARK: - private property
  /// 매물 검색의 최근 검색어와 섞이지 않게 따로 저장한다.
  private static let recentKeywordsKey = "crewLatestSearchText"
  private static let maxRecentCount = 10
  private let crewScheduleUsecase: CrewScheduleUsecasable
  private let localStorageUsecase: LocalStorageUsecasable
  /// 실행한 검색어. 입력 칸 글자와 달리 검색을 실행한 뒤에만 바뀐다.
  @ObservationIgnored private var searchedKeyword: String?
  /// 지역 자동완성을 눌러 찾았을 때 그 지역. 검색어를 직접 입력해 찾으면 nil.
  @ObservationIgnored private var searchedRegion: CrewScheduleRegion?
  /// 검색을 실행하며 입력 칸에 채운 글자. 이 값과 같으면 사용자가 고친 것이 아니다.
  @ObservationIgnored private var appliedQuery = ""
  @ObservationIgnored private var nextCursor: Int?
  @ObservationIgnored private var hasNext = false
  @ObservationIgnored private var isLoadingNextPage = false
  /// 마지막으로 시작한 결과 요청. 늦게 온 이전 응답을 버린다.
  @ObservationIgnored private var latestRequestID = UUID()
  @ObservationIgnored private var suggestionTask: Task<Void, Never>?

  // MARK: - life cycle
  init(
    crewScheduleUsecase: CrewScheduleUsecasable,
    auctionSearchFilterUsecase: AuctionSearchFilterUsecasable,
    localStorageUsecase: LocalStorageUsecasable
  ) {
    self.crewScheduleUsecase = crewScheduleUsecase
    self.localStorageUsecase = localStorageUsecase
    self.filter = CrewFilterModelData(
      crewScheduleUsecase: crewScheduleUsecase,
      auctionSearchFilterUsecase: auctionSearchFilterUsecase,
      defaultSort: .relevance,
      sortOptions: ReportCrewSortType.searchOptions
    )
    filter.baseCondition = { [weak self] in
      CrewScheduleSearchCondition(
        regions: self?.searchedRegion.map { [$0] } ?? [],
        keyword: self?.searchedKeyword
      )
    }
    filter.onChange = { [weak self] in
      await self?.reload()
    }
  }

  // MARK: - internal method
  func onAppear() async {
    recentKeywords = await localStorageUsecase.getModel(forKey: Self.recentKeywordsKey, as: [String].self) ?? []
    await filter.loadRegions()
  }

  /// 입력 칸 글자가 바뀔 때. 비면 최근 검색어로, 글자가 있으면 자동완성으로 간다.
  func queryChanged() {
    guard query != appliedQuery else { return }
    appliedQuery = ""
    suggestionTask?.cancel()
    let keyword = highlightKeyword
    guard !keyword.isEmpty else {
      phase = .bridge
      suggestions = CrewSearchSuggestions(regions: [], schedules: [], leaders: [])
      return
    }
    phase = .typing
    // 글자마다 요청하지 않도록 입력이 잠깐 멈췄을 때만 부른다.
    suggestionTask = Task { @MainActor [weak self] in
      try? await Task.sleep(for: .milliseconds(250))
      guard !Task.isCancelled, let self else { return }
      let result = try? await self.crewScheduleUsecase.fetchSuggestions(keyword: keyword)
      guard !Task.isCancelled, self.phase == .typing else { return }
      self.suggestions = result ?? CrewSearchSuggestions(regions: [], schedules: [], leaders: [])
    }
  }

  /// 키보드의 검색
  func submit() async {
    let keyword = highlightKeyword
    guard !keyword.isEmpty else { return }
    await search(keyword: keyword, region: nil)
  }

  func selectRecent(_ keyword: String) async {
    await search(keyword: keyword, region: nil)
  }

  /// 지역 자동완성은 그 지역으로 좁혀 찾는다. 이름이 같은 다른 지역이 섞이지 않는다.
  /// 지역 이름을 검색어로도 보내 직접 입력해 찾을 때와 같이 정확도순, 모집이 끝난 크루 포함 규칙을 따르게 한다.
  func selectRegion(_ suggestion: CrewSearchSuggestion) async {
    guard let region = suggestion.region else { return }
    let name = region.district ?? region.city ?? region.province
    await search(keyword: name, region: region)
  }

  /// 결과 없음 화면의 '모집예정 크루도 보기'
  func showUpcoming() async {
    guard !filter.isUpcomingIncluded else { return }
    await filter.toggleUpcoming()
  }

  /// ← 를 눌렀을 때 검색 전 화면으로 돌아간다. 이미 검색 전이면 false 를 돌려줘 화면을 닫게 한다.
  func backToBridge() -> Bool {
    guard phase != .bridge else { return false }
    suggestionTask?.cancel()
    latestRequestID = UUID()
    appliedQuery = ""
    query = ""
    phase = .bridge
    results = []
    totalCount = nil
    return true
  }

  func removeRecent(_ keyword: String) async {
    recentKeywords.removeAll { $0 == keyword }
    await localStorageUsecase.setModel(recentKeywords, forKey: Self.recentKeywordsKey)
  }

  func removeAllRecents() async {
    recentKeywords = []
    await localStorageUsecase.setModel(recentKeywords, forKey: Self.recentKeywordsKey)
  }

  /// 마지막 항목이 보이면 다음 커서 페이지를 붙인다.
  func loadNextPageIfNeeded(currentItem: ReportCrewItem) async {
    guard hasNext, !isLoadingNextPage, currentItem.id == results.last?.id else { return }
    let requestID = latestRequestID
    isLoadingNextPage = true
    defer { isLoadingNextPage = false }
    do {
      let page = try await crewScheduleUsecase.searchSchedules(condition: filter.condition, cursor: nextCursor)
      guard requestID == latestRequestID else { return }
      apply(page, append: true)
    } catch {
      guard requestID == latestRequestID, !Self.isCancellation(error) else { return }
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  // MARK: - private method

  private func search(keyword: String, region: CrewScheduleRegion?) async {
    suggestionTask?.cancel()
    searchedKeyword = keyword
    searchedRegion = region
    appliedQuery = keyword
    query = keyword
    phase = .result
    await saveRecent(keyword)
    await reload()
  }

  private func reload() async {
    isLoading = true
    defer { isLoading = false }
    let requestID = UUID()
    latestRequestID = requestID
    do {
      let page = try await crewScheduleUsecase.searchSchedules(condition: filter.condition, cursor: nil)
      guard requestID == latestRequestID else { return }
      apply(page, append: false)
    } catch {
      guard requestID == latestRequestID, !Self.isCancellation(error) else { return }
      results = []
      totalCount = nil
      hasNext = false
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  private func apply(_ page: CrewCursorPage<CrewSchedule>, append: Bool) {
    let items = page.items.map { ReportCrewItem(schedule: $0) }
    results = append ? results + items : items
    nextCursor = page.cursor
    hasNext = page.hasNext
    if !append {
      totalCount = page.totalCount
    }
  }

  /// 최근에 찾은 것이 맨 위로 오고 같은 검색어는 한 번만 남긴다.
  private func saveRecent(_ keyword: String) async {
    var keywords = recentKeywords.filter { $0 != keyword }
    keywords.insert(keyword, at: 0)
    recentKeywords = Array(keywords.prefix(Self.maxRecentCount))
    await localStorageUsecase.setModel(recentKeywords, forKey: Self.recentKeywordsKey)
  }

  private static func isCancellation(_ error: Error) -> Bool {
    if error is CancellationError { return true }
    if let urlError = error as? URLError, urlError.code == .cancelled { return true }
    return false
  }
}

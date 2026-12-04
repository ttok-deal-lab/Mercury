//
//  CrewPropertySearchModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

/// 물건 검색 (E2-1). 경매 물건을 이름이나 주소로 찾아 고른다.
// 비동기 메서드가 메인 스레드 밖에서 상태를 바꾸면 화면 갱신이 빠질 수 있어 메인 액터에 묶는다.
@MainActor
@Observable
final class CrewPropertySearchModelData {
  var query: String = ""
  private(set) var results: [CrewCreatePropertyItem] = []
  private(set) var totalCount: Int = 0
  private(set) var hasSearched = false
  private(set) var selection: CrewPropertySelection
  var isLoading: Bool = false
  var error: Error?

  /// 고른 물건 (검색어를 바꿔도 남는다)
  private(set) var pickedItems: [Int: CrewCreatePropertyItem] = [:]

  var newItems: [CrewCreatePropertyItem] {
    selection.newIDs.compactMap { pickedItems[$0] }
  }

  // MARK: - private property
  private let auctionListUsecase: AuctionSalesListUsecasable
  private var filter = CurrentAuctionFilter()
  private var searchTask: Task<Void, Never>?
  private var isLoadingNext = false
  private var hasNext = true

  // MARK: - life cycle
  init(lockedIDs: [Int], auctionListUsecase: AuctionSalesListUsecasable) {
    self.selection = CrewPropertySelection(lockedIDs: lockedIDs)
    self.auctionListUsecase = auctionListUsecase
  }

  // MARK: - internal method

  /// 입력이 멈추면 찾는다 (두 글자부터).
  func queryChanged() {
    searchTask?.cancel()
    let keyword = query.trimmingCharacters(in: .whitespaces)
    guard keyword.count >= 2 else { return }
    searchTask = Task { [weak self] in
      try? await Task.sleep(nanoseconds: 400_000_000)
      guard !Task.isCancelled else { return }
      await self?.search(keyword)
    }
  }

  func submit() async {
    searchTask?.cancel()
    let keyword = query.trimmingCharacters(in: .whitespaces)
    guard !keyword.isEmpty else { return }
    await search(keyword)
  }

  func loadNextPageIfNeeded(currentItem: CrewCreatePropertyItem) async {
    guard hasNext, !isLoadingNext, currentItem.id == results.last?.id else { return }
    isLoadingNext = true
    defer { isLoadingNext = false }
    do {
      let next = try await auctionListUsecase.fetchNextAuctionSales(filter: filter)
      guard !next.isEmpty else {
        hasNext = false
        return
      }
      let existing = Set(results.map(\.id))
      results.append(contentsOf: next.map(CrewCreatePropertyItem.init).filter { !existing.contains($0.id) })
    } catch {
      hasNext = false
    }
  }

  func toggle(_ item: CrewCreatePropertyItem) {
    guard !item.isSoldOut || selection.order(of: item.id) != nil else { return }
    if selection.toggle(item.id) {
      pickedItems[item.id] = item
    } else {
      MercuryToast.shared.present(title: L10n.crewCreateTargetLimit, toastType: .urgent)
    }
  }

  // MARK: - private method

  private func search(_ keyword: String) async {
    filter = CurrentAuctionFilter()
    filter.keyword = keyword
    isLoading = true
    defer { isLoading = false }
    do {
      let result = try await auctionListUsecase.fetchAuctionSales(filter: filter)
      // 늦게 온 이전 검색 결과는 버린다.
      guard keyword == query.trimmingCharacters(in: .whitespaces) else { return }
      results = result.items.map(CrewCreatePropertyItem.init)
      totalCount = result.auctionCount ?? results.count
      hasNext = !result.items.isEmpty
      hasSearched = true
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }
}

//
//  PointHistoryModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain

@MainActor
@Observable
final class PointHistoryModelData {
  // MARK: - internal property
  private(set) var balance: CrewPointBalance?
  private(set) var entries: [CrewPointEntry] = []
  private(set) var filter: PointHistoryFilterType = .all
  /// 첫 조회가 끝났는지. 끝나기 전에는 빈 목록 문구를 보이지 않는다.
  private(set) var hasLoaded = false
  var error: Error?

  // MARK: - private property
  private let pointUsecase: CrewPointUsecasable
  @ObservationIgnored private var nextCursor: Int?
  @ObservationIgnored private var hasNext = false
  @ObservationIgnored private var isLoadingNextPage = false
  /// 칩을 빠르게 바꿀 때 늦게 온 이전 칩의 응답을 버리기 위한 표시
  @ObservationIgnored private var latestRequestID = UUID()

  // MARK: - life cycle
  init(pointUsecase: CrewPointUsecasable) {
    self.pointUsecase = pointUsecase
  }

  // MARK: - internal method

  func onAppear() async {
    guard !hasLoaded else { return }
    await refresh()
  }

  /// 당겨서 새로고침. 보유 포인트와 지금 칩의 첫 페이지를 다시 받는다.
  func refresh() async {
    async let balance: Void = loadBalance()
    async let firstPage: Void = loadFirstPage()
    _ = await (balance, firstPage)
    hasLoaded = true
  }

  func select(_ filter: PointHistoryFilterType) async {
    guard filter != self.filter else { return }
    self.filter = filter
    await loadFirstPage()
  }

  /// 마지막 항목이 보이면 다음 커서 페이지를 붙인다.
  func loadNextPageIfNeeded(currentItem: CrewPointEntry) async {
    guard hasNext, !isLoadingNextPage, currentItem.id == entries.last?.id else { return }
    let requestID = latestRequestID
    isLoadingNextPage = true
    defer { isLoadingNextPage = false }
    do {
      let page = try await pointUsecase.fetchEntries(type: filter.entryType, cursor: nextCursor)
      guard requestID == latestRequestID else { return }
      apply(page, append: true)
    } catch {
      guard requestID == latestRequestID, !Self.isCancellation(error) else { return }
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  // MARK: - private method

  private func loadBalance() async {
    do {
      balance = try await pointUsecase.fetchBalance()
    } catch {
      guard !Self.isCancellation(error) else { return }
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  private func loadFirstPage() async {
    let requestID = UUID()
    latestRequestID = requestID
    do {
      let page = try await pointUsecase.fetchEntries(type: filter.entryType, cursor: nil)
      guard requestID == latestRequestID else { return }
      apply(page, append: false)
    } catch {
      guard requestID == latestRequestID, !Self.isCancellation(error) else { return }
      entries = []
      hasNext = false
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  private func apply(_ page: CrewCursorPage<CrewPointEntry>, append: Bool) {
    entries = append ? entries + page.items : page.items
    nextCursor = page.cursor
    hasNext = page.hasNext
  }

  private static func isCancellation(_ error: Error) -> Bool {
    if error is CancellationError { return true }
    if let urlError = error as? URLError, urlError.code == .cancelled { return true }
    return false
  }
}

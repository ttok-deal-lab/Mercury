//
//  ReportPurchaseHistoryModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain

@MainActor
@Observable
final class ReportPurchaseHistoryModelData {
  // MARK: - internal property
  /// 결제를 마친 크루장 보고서 구매. 서버 순서(최근 주문순) 그대로
  private(set) var orders: [CrewOrder] = []
  private(set) var hasLoaded = false
  var error: Error?

  // MARK: - private property
  private let orderUsecase: CrewOrderUsecasable
  @ObservationIgnored private var nextCursor: Int?
  @ObservationIgnored private var hasNext = false
  @ObservationIgnored private var isLoading = false
  /// 한 번에 이어서 받을 최대 페이지 수. 결제 전 주문만 있는 페이지가 이어져도 끝없이 받지 않게 막는다.
  private static let maxPagesPerLoad = 5

  // MARK: - life cycle
  init(orderUsecase: CrewOrderUsecasable) {
    self.orderUsecase = orderUsecase
  }

  // MARK: - internal method

  func onAppear() async {
    guard !hasLoaded else { return }
    await refresh()
  }

  func refresh() async {
    await load(append: false)
    hasLoaded = true
  }

  /// 마지막 카드가 보이면 다음 커서 페이지를 붙인다.
  func loadNextPageIfNeeded(currentItem: CrewOrder) async {
    guard hasNext, currentItem.id == orders.last?.id else { return }
    await load(append: true)
  }

  // MARK: - private method

  /// 구매 내역 API 는 결제 전(READY, PENDING)이나 실패한 주문도 주므로 결제를 마친 것만 남긴다.
  /// 남긴 것이 하나도 없는 페이지면 다음 페이지를 이어서 받는다.
  private func load(append: Bool) async {
    guard !isLoading else { return }
    isLoading = true
    defer { isLoading = false }
    var cursor = append ? nextCursor : nil
    var collected: [CrewOrder] = []
    do {
      for _ in 0..<Self.maxPagesPerLoad {
        let page = try await orderUsecase.fetchOrders(productType: .reportPurchase, cursor: cursor)
        collected += page.items.filter(Self.isPurchased)
        cursor = page.cursor
        hasNext = page.hasNext
        if !collected.isEmpty || !page.hasNext { break }
      }
      nextCursor = cursor
      orders = append ? orders + collected : collected
    } catch {
      if error is CancellationError { return }
      if let urlError = error as? URLError, urlError.code == .cancelled { return }
      if !append { orders = [] }
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  private static func isPurchased(_ order: CrewOrder) -> Bool {
    guard order.productType == .reportPurchase, order.report != nil else { return false }
    switch order.status {
    case .paid, .partialRefunded: return true
    default: return false
    }
  }
}

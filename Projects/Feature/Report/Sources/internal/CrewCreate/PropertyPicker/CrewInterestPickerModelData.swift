//
//  CrewInterestPickerModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

/// 찜한 물건 불러오기 (E2). 찜한 물건을 모두 받아 지역 칩으로 나누고, 고른 순서대로 번호를 붙인다.
// 비동기 메서드가 메인 스레드 밖에서 상태를 바꾸면 화면 갱신이 빠질 수 있어 메인 액터에 묶는다.
@MainActor
@Observable
final class CrewInterestPickerModelData {
  private(set) var items: [CrewCreatePropertyItem] = []
  /// nil 이면 전체
  var selectedRegion: String?
  private(set) var selection: CrewPropertySelection
  private(set) var hasLoaded = false
  var isLoading: Bool = false
  var error: Error?

  /// 찜한 물건에 있는 지역 (처음 나온 순서)
  var regions: [String] {
    var seen = Set<String>()
    return items.compactMap(\.regionName).filter { seen.insert($0).inserted }
  }

  var visibleItems: [CrewCreatePropertyItem] {
    guard let selectedRegion else { return items }
    return items.filter { $0.regionName == selectedRegion }
  }

  /// 새로 고른 물건 (고른 순서)
  var newItems: [CrewCreatePropertyItem] {
    selection.newIDs.compactMap { id in items.first { $0.id == id } }
  }

  // MARK: - private property
  private let interestUsecase: AuctionInterestUsecasable
  /// 찜 목록이 아주 길어도 끝없이 받지 않는다 (한 번에 20개)
  private static let maxPageCount = 10

  // MARK: - life cycle
  init(lockedIDs: [Int], interestUsecase: AuctionInterestUsecasable) {
    self.selection = CrewPropertySelection(lockedIDs: lockedIDs)
    self.interestUsecase = interestUsecase
  }

  // MARK: - internal method

  func onAppear() async {
    guard !hasLoaded else { return }
    isLoading = true
    defer {
      isLoading = false
      hasLoaded = true
    }
    do {
      await interestUsecase.resetPagination()
      var loaded = try await interestUsecase.loadInterest()
      for _ in 1..<Self.maxPageCount {
        let next = try await interestUsecase.loadNextInterest()
        guard !next.isEmpty else { break }
        loaded.append(contentsOf: next)
      }
      var seen = Set<Int>()
      items = loaded.filter { seen.insert($0.id).inserted }.map(CrewCreatePropertyItem.init)
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  /// 매각된 물건은 고를 수 없다. 10개가 찼으면 안내한다.
  func toggle(_ item: CrewCreatePropertyItem) {
    guard !item.isSoldOut || selection.order(of: item.id) != nil else { return }
    if !selection.toggle(item.id) {
      MercuryToast.shared.present(title: L10n.crewCreateTargetLimit, toastType: .urgent)
    }
  }
}

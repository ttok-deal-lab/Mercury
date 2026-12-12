//
//  CrewManageMembersModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

/// 크루원 전체 (E6-5). 칩을 바꾸면 그 상태만 다시 받는다.
// 비동기 메서드가 메인 스레드 밖에서 상태를 바꾸면 화면 갱신이 빠질 수 있어 메인 액터에 묶는다.
@MainActor
@Observable
final class CrewManageMembersModelData {
  // MARK: - internal property
  private(set) var selectedFilter: CrewManageMemberFilterType = .all
  private(set) var matches: [CrewMatch] = []
  private(set) var counts: CrewLeaderMatchCounts?
  private(set) var hasLoaded = false
  var isLoading = false
  var error: Error?

  var items: [CrewManageMemberItem] {
    matches.map { CrewManageMemberItem(match: $0) }
  }

  /// 예) 전체 7. 수를 받기 전에는 이름만
  func chipTitle(_ filter: CrewManageMemberFilterType) -> String {
    guard let counts else { return filter.title }
    return "\(filter.title) \(filter.count(in: counts))"
  }

  // MARK: - private property
  private let scheduleID: Int
  private let operationUsecase: CrewOperationUsecasable
  @ObservationIgnored private var latestRequestID = UUID()

  // MARK: - life cycle
  init(scheduleID: Int, operationUsecase: CrewOperationUsecasable) {
    self.scheduleID = scheduleID
    self.operationUsecase = operationUsecase
  }

  // MARK: - internal method

  func onAppear() async {
    await load(showsLoading: !hasLoaded)
  }

  func select(_ filter: CrewManageMemberFilterType) async {
    guard filter != selectedFilter else { return }
    selectedFilter = filter
    await load(showsLoading: true)
  }

  // MARK: - private method

  private func load(showsLoading: Bool) async {
    let requestID = UUID()
    latestRequestID = requestID
    if showsLoading { isLoading = true }
    defer {
      if showsLoading { isLoading = false }
      hasLoaded = true
    }
    do {
      let result = try await operationUsecase.fetchCrewMembers(scheduleId: scheduleID, filter: selectedFilter.filter)
      // 칩을 빠르게 바꾸면 늦게 온 앞 요청의 결과는 버린다.
      guard requestID == latestRequestID else { return }
      matches = result.matches
      counts = result.counts
    } catch {
      guard requestID == latestRequestID else { return }
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }
}

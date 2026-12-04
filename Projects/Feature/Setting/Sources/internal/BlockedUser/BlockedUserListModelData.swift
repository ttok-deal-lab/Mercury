//
//  BlockedUserListModelData.swift
//  Setting
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain

@MainActor
@Observable
final class BlockedUserListModelData {
  // MARK: - internal property
  /// 최근에 차단한 순서 (서버 순서 그대로)
  private(set) var users: [CrewUserBlock] = []
  private(set) var hasLoaded = false
  /// 해제 요청 중인 사용자. 같은 버튼을 연타해도 한 번만 보낸다.
  private(set) var unblockingUserIDs: Set<Int> = []
  var error: Error?

  // MARK: - private property
  private let crewCommunityUsecase: CrewCommunityUsecasable
  @ObservationIgnored private var nextCursor: Int?
  @ObservationIgnored private var hasNext = false
  @ObservationIgnored private var isLoadingPage = false

  // MARK: - life cycle
  init(crewCommunityUsecase: CrewCommunityUsecasable) {
    self.crewCommunityUsecase = crewCommunityUsecase
  }

  // MARK: - internal method

  func onAppear() async {
    guard !hasLoaded else { return }
    await refresh()
  }

  func refresh() async {
    await loadPage(cursor: nil)
    hasLoaded = true
  }

  /// 마지막 행이 보이면 다음 커서 페이지를 붙인다.
  func loadNextPageIfNeeded(currentItem: CrewUserBlock) async {
    guard hasNext, currentItem.id == users.last?.id else { return }
    await loadPage(cursor: nextCursor)
  }

  /// 팝업 없이 바로 해제하고 목록에서 뺀다 (B1-7). 성공하면 토스트에 쓸 닉네임을 돌려준다.
  func unblock(_ user: CrewUserBlock) async -> Bool {
    guard !unblockingUserIDs.contains(user.id) else { return false }
    unblockingUserIDs.insert(user.id)
    defer { unblockingUserIDs.remove(user.id) }
    do {
      try await crewCommunityUsecase.unblockUser(targetUserId: user.targetUserId)
      users.removeAll { $0.id == user.id }
      return true
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
      return false
    }
  }

  // MARK: - private method

  private func loadPage(cursor: Int?) async {
    guard !isLoadingPage else { return }
    isLoadingPage = true
    defer { isLoadingPage = false }
    do {
      let page = try await crewCommunityUsecase.fetchBlockedUsers(cursor: cursor)
      users = cursor == nil ? page.items : users + page.items
      nextCursor = page.cursor
      hasNext = page.hasNext
    } catch {
      if error is CancellationError { return }
      if let urlError = error as? URLError, urlError.code == .cancelled { return }
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }
}

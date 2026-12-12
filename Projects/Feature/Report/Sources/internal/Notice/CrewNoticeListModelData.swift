//
//  CrewNoticeListModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

// 비동기 응답이 화면 상태를 메인 밖에서 동시에 바꾸지 않게 메인 액터에서 갱신한다.
@Observable
@MainActor
final class CrewNoticeListModelData {
  // MARK: - internal property
  let scheduleID: Int
  var notices: [CrewScheduleNotice] = []
  var isLoading = false
  /// 첫 페이지를 받은 뒤에만 빈 문구를 보여준다.
  var hasLoaded = false
  /// 크루장과 참가 확정 크루원이 아니면 서버가 403 으로 막는다. 안내 팝업 뒤 화면을 닫는다.
  var isForbidden = false
  /// 보는 사람이 이 크루의 크루장이면 크루장 공지마다 ⋯ (수정, 삭제)
  private(set) var isLeader = false
  /// 펼친 공지 (아코디언). 들어오면 맨 위 공지만 펼쳐 둔다.
  private(set) var expandedIDs: Set<Int> = []
  var error: Error?

  // MARK: - private property
  private let crewNoticeUsecase: CrewNoticeUsecasable
  /// 보는 사람이 크루장인지 알려고 크루를 받는다 (공지 응답에는 보는 사람 역할이 없다).
  private let crewScheduleUsecase: CrewScheduleUsecasable?
  @ObservationIgnored private var nextCursor: Int?
  @ObservationIgnored private var hasNext = false
  @ObservationIgnored private var isFetching = false

  // MARK: - life cycle
  init(scheduleID: Int, crewNoticeUsecase: CrewNoticeUsecasable, crewScheduleUsecase: CrewScheduleUsecasable? = nil) {
    self.scheduleID = scheduleID
    self.crewNoticeUsecase = crewNoticeUsecase
    self.crewScheduleUsecase = crewScheduleUsecase
  }

  // MARK: - internal method

  func onAppear() async {
    if !hasLoaded {
      async let viewerRole = fetchViewerRole()
      await reload(showsLoading: true)
      isLeader = await viewerRole == .leader
    } else if isLeader {
      // 크루장이 공지를 고치고 돌아오면 바뀐 내용을 다시 받는다.
      await reload(showsLoading: false)
    }
  }

  func isExpanded(_ notice: CrewScheduleNotice) -> Bool {
    expandedIDs.contains(notice.id)
  }

  func toggleExpanded(_ notice: CrewScheduleNotice) {
    if expandedIDs.remove(notice.id) == nil {
      expandedIDs.insert(notice.id)
    }
  }

  /// 크루장이 쓴 공지만 고치고 지울 수 있다 (자동 공지 제외).
  func canManage(_ notice: CrewScheduleNotice) -> Bool {
    isLeader && notice.authorType == .leader
  }

  func delete(_ notice: CrewScheduleNotice) async {
    isLoading = true
    defer { isLoading = false }
    do {
      try await crewNoticeUsecase.deleteNotice(scheduleId: scheduleID, noticeId: notice.id)
      MercuryToast.shared.present(title: L10n.crewManageNoticeDeleted, toastType: .common)
      notices.removeAll { $0.id == notice.id }
      await reload(showsLoading: false)
    } catch {
      handle(error)
    }
  }

  /// 당겨서 새로고침
  func refresh() async {
    await reload(showsLoading: false)
  }

  /// 마지막 공지가 보이면 다음 페이지를 받는다.
  func loadMoreIfNeeded(current notice: CrewScheduleNotice) async {
    guard hasNext, !isFetching, notice.id == notices.last?.id else { return }
    isFetching = true
    defer { isFetching = false }
    do {
      let page = try await crewNoticeUsecase.fetchNotices(scheduleId: scheduleID, cursor: nextCursor)
      // 사이에 새 공지가 올라오면 같은 공지가 다시 올 수 있어 걸러낸다.
      let knownIDs = Set(notices.map(\.id))
      notices += page.items.filter { !knownIDs.contains($0.id) }
      apply(page)
    } catch {
      handle(error)
    }
  }

  // MARK: - private method

  private func reload(showsLoading: Bool) async {
    guard !isFetching else { return }
    isFetching = true
    if showsLoading { isLoading = true }
    defer {
      isFetching = false
      if showsLoading { isLoading = false }
    }
    do {
      let page = try await crewNoticeUsecase.fetchNotices(scheduleId: scheduleID, cursor: nil)
      notices = page.items
      apply(page)
      // 새로고침이나 수정 뒤에는 사용자가 펼쳐 둔 그대로 둔다.
      if !hasLoaded, let first = page.items.first {
        expandedIDs = [first.id]
      }
      hasLoaded = true
    } catch {
      handle(error)
    }
  }

  /// 크루를 받지 못하면 크루원으로 보고 메뉴를 숨긴다.
  private func fetchViewerRole() async -> CrewViewerRoleType? {
    guard let crewScheduleUsecase else { return nil }
    return try? await crewScheduleUsecase.fetchSchedule(id: scheduleID).viewer?.role
  }

  private func apply(_ page: CrewCursorPage<CrewScheduleNotice>) {
    hasNext = page.hasNext && page.cursor != nil
    nextCursor = page.cursor
  }

  private func handle(_ error: Error) {
    if error is CancellationError { return }
    if let urlError = error as? URLError, urlError.code == .cancelled { return }
    if let serverError = error as? CrewServerError, serverError.statusCode == 403 {
      isForbidden = true
      return
    }
    self.error = error.toMercuryError() ?? MercuryError(.unknown)
  }
}

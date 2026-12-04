//
//  CrewNoticeListModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain

// 비동기 응답이 화면 상태를 메인 밖에서 동시에 바꾸지 않게 메인 액터에서 갱신한다.
@Observable
@MainActor
final class CrewNoticeListModelData {
  // MARK: - internal property
  var notices: [CrewScheduleNotice] = []
  var isLoading = false
  /// 첫 페이지를 받은 뒤에만 빈 문구를 보여준다.
  var hasLoaded = false
  /// 크루장과 참가 확정 크루원이 아니면 서버가 403 으로 막는다. 안내 팝업 뒤 화면을 닫는다.
  var isForbidden = false
  var error: Error?

  // MARK: - private property
  private let scheduleID: Int
  private let crewNoticeUsecase: CrewNoticeUsecasable
  @ObservationIgnored private var nextCursor: Int?
  @ObservationIgnored private var hasNext = false
  @ObservationIgnored private var isFetching = false

  // MARK: - life cycle
  init(scheduleID: Int, crewNoticeUsecase: CrewNoticeUsecasable) {
    self.scheduleID = scheduleID
    self.crewNoticeUsecase = crewNoticeUsecase
  }

  // MARK: - internal method

  func onAppear() async {
    guard !hasLoaded else { return }
    await reload(showsLoading: true)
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
      hasLoaded = true
    } catch {
      handle(error)
    }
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

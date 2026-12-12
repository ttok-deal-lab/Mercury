//
//  ReportModelData.swift
//  Report
//
//  Created by 송하민 on 4/13/25.
//

import SwiftUI
import Combine

import AppFoundation
import Domain
import UIComponent

// 비동기 메서드가 메인 스레드 밖에서 상태를 바꾸면 화면 갱신이 빠질 수 있어 메인 액터에 묶는다.
@MainActor
@Observable
final class ReportModelData {
  // MARK: - internal property
  var crewList: [ReportCrewItem] = []
  /// 조건에 맞는 전체 크루 수. 서버가 첫 페이지에만 준다.
  var totalCount: Int?
  /// 서버 크루장 상태. 신청 이력이 없으면 nil.
  var crewLeaderStatus: CrewLeaderStatusType?
  /// 운영팀이 거절·휴면·정지 처리할 때 남긴 사유.
  var crewLeaderStatusReason: String?
  /// 승인된 크루장의 크루 요약 (D3-1). 크루장이 아니면 nil
  var leaderSummary: CrewLeaderScheduleSummary?
  var isLoading: Bool = false
  var error: Error?
  /// 필터 칩, 정렬, 시트 상태
  let filter: CrewFilterModelData

  var bannerType: ReportCrewLeaderBannerType {
    ReportCrewLeaderBannerType(status: crewLeaderStatus, reason: crewLeaderStatusReason)
  }

  /// 승인 뒤 첫 크루를 만들면 배너 대신 운영 중인 크루를 보여준다 (D3, D3-1).
  var operatingSummary: CrewLeaderScheduleSummary? {
    guard crewLeaderStatus == .active, let leaderSummary else { return nil }
    let createdCount = leaderSummary.statusCounts.values.reduce(0, +)
    return createdCount > 0 ? leaderSummary : nil
  }

  var isEmpty: Bool {
    crewList.isEmpty && !isLoading
  }

  /// 같은 종류 나열은 쉼표로 잇는다. 시트 값에는 쉼표를 넣을 수 없어 코드에서 잇는다.
  var listTitle: String {
    guard filter.isUpcomingIncluded else { return L10n.reportCrewStatusRecruiting }
    return [L10n.reportCrewStatusRecruiting, L10n.reportCrewListUpcoming].joined(separator: ", ")
  }

  // MARK: - private property
  private let crewLeaderUsecase: CrewLeaderUsecasable
  private let crewScheduleUsecase: CrewScheduleUsecasable
  private let crewOperationUsecase: CrewOperationUsecasable
  private var nextCursor: Int?
  private var hasNext: Bool = false
  private var isLoadingNextPage: Bool = false
  /// 마지막으로 시작한 목록 요청. 필터를 빨리 바꾸거나 화면 진입 로드와 겹치면 늦게 온 이전 응답을 버린다.
  private var latestRequestID = UUID()

  // MARK: - life cycle
  init(
    crewLeaderUsecase: CrewLeaderUsecasable,
    crewScheduleUsecase: CrewScheduleUsecasable,
    auctionSearchFilterUsecase: AuctionSearchFilterUsecasable,
    crewOperationUsecase: CrewOperationUsecasable
  ) {
    self.crewLeaderUsecase = crewLeaderUsecase
    self.crewScheduleUsecase = crewScheduleUsecase
    self.crewOperationUsecase = crewOperationUsecase
    self.filter = CrewFilterModelData(
      crewScheduleUsecase: crewScheduleUsecase,
      auctionSearchFilterUsecase: auctionSearchFilterUsecase,
      defaultSort: .deadlineAsc,
      sortOptions: ReportCrewSortType.listOptions
    )
    filter.onChange = { [weak self] in
      await self?.reload()
    }
  }

  // MARK: - internal method
  func onAppear() async {
    isLoading = true
    defer { isLoading = false }
    await loadCrewLeaderStatus()
    await filter.loadRegions()
    await loadFirstPage()
  }

  /// 당겨서 새로고침. 남은 자리는 실시간으로 오지 않아 이때와 화면 진입 때 갱신된다.
  func refresh() async {
    await loadCrewLeaderStatus()
    await loadFirstPage()
  }

  /// 마지막 항목이 보이면 다음 커서 페이지를 붙인다.
  func loadNextPageIfNeeded(currentItem: ReportCrewItem) async {
    guard hasNext, !isLoadingNextPage, currentItem.id == crewList.last?.id else { return }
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

  private func reload() async {
    isLoading = true
    defer { isLoading = false }
    await loadFirstPage()
  }

  private func loadFirstPage() async {
    let requestID = UUID()
    latestRequestID = requestID
    do {
      let page = try await crewScheduleUsecase.searchSchedules(condition: filter.condition, cursor: nil)
      guard requestID == latestRequestID else { return }
      apply(page, append: false)
    } catch {
      // 화면을 떠나 .task 가 취소된 경우는 실패가 아니라 목록을 지우거나 alert 를 띄우지 않는다.
      guard requestID == latestRequestID, !Self.isCancellation(error) else { return }
      crewList = []
      totalCount = nil
      hasNext = false
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  private func apply(_ page: CrewCursorPage<CrewSchedule>, append: Bool) {
    let items = page.items.map { ReportCrewItem(schedule: $0) }
    crewList = append ? crewList + items : items
    nextCursor = page.cursor
    hasNext = page.hasNext
    if !append {
      totalCount = page.totalCount
    }
  }

  private static func isCancellation(_ error: Error) -> Bool {
    if error is CancellationError { return true }
    if let urlError = error as? URLError, urlError.code == .cancelled { return true }
    return false
  }

  /// 배너 분기용 조회. 실패해도 탭 진입마다 alert 를 띄우지 않도록 비크루장으로 두고 로그만 남긴다.
  private func loadCrewLeaderStatus() async {
    do {
      let info = try await crewLeaderUsecase.fetchMyCrewLeaderInfo()
      crewLeaderStatus = info?.status
      crewLeaderStatusReason = info?.statusReason
      // 크루장이면 운영 중인 크루 요약을 받는다. 실패하면 배너로 남긴다.
      leaderSummary = info?.status == .active ? try? await crewOperationUsecase.fetchSummary() : nil
    } catch {
      crewLeaderStatus = nil
      crewLeaderStatusReason = nil
      leaderSummary = nil
      Log.debug("크루장 정보 조회 실패: \(error)")
    }
  }
}

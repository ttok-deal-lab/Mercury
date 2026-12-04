//
//  MyCrewReportsModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain

/// 내 크루의 보고서 탭 두 개: 올린 보고서(C2-5), 크루장 보고서(C2-6).
/// 보고서를 사고 돌아오면 '구매 완료'로 바뀌어야 해서 탭을 고르거나 화면에 돌아올 때마다 첫 페이지를 다시 받는다.
// 비동기 메서드가 메인 스레드 밖에서 상태를 바꾸면 화면 갱신이 빠질 수 있어 메인 액터에 묶는다.
@MainActor
@Observable
final class MyCrewReportsModelData {
  // MARK: - internal property
  private(set) var myReports: [CrewReport] = []
  private(set) var leaderReports: [CrewLeaderReport] = []
  /// 첫 페이지를 받은 뒤에만 빈 문구를 보여준다.
  private(set) var hasLoadedMyReports = false
  private(set) var hasLoadedLeaderReports = false
  var error: Error?

  // MARK: - private property
  private let crewReportUsecase: CrewReportUsecasable
  @ObservationIgnored private var myReportsCursor: Int?
  @ObservationIgnored private var myReportsHasNext = false
  @ObservationIgnored private var leaderReportsCursor: Int?
  @ObservationIgnored private var leaderReportsHasNext = false
  @ObservationIgnored private var isFetchingNext = false

  // MARK: - life cycle
  init(crewReportUsecase: CrewReportUsecasable) {
    self.crewReportUsecase = crewReportUsecase
  }

  // MARK: - internal method

  /// 보고서 탭의 첫 페이지를 받는다. 참여한 크루 탭이면 할 일이 없다.
  func load(_ tab: MyCrewTabType) async {
    do {
      switch tab {
      case .myReport:
        let page = try await crewReportUsecase.fetchMyMemberReports(cursor: nil)
        myReports = page.items
        myReportsCursor = page.cursor
        myReportsHasNext = page.hasNext && page.cursor != nil
        hasLoadedMyReports = true
      case .leaderReport:
        let page = try await crewReportUsecase.fetchJoinedLeaderReports(cursor: nil)
        leaderReports = page.items
        leaderReportsCursor = page.cursor
        leaderReportsHasNext = page.hasNext && page.cursor != nil
        hasLoadedLeaderReports = true
      case .joined:
        break
      }
    } catch {
      handle(error)
    }
  }

  /// 올린 보고서의 마지막 카드가 보이면 다음 페이지를 받는다.
  func loadMoreMyReportsIfNeeded(current report: CrewReport) async {
    guard myReportsHasNext, !isFetchingNext, report.id == myReports.last?.id else { return }
    isFetchingNext = true
    defer { isFetchingNext = false }
    do {
      let page = try await crewReportUsecase.fetchMyMemberReports(cursor: myReportsCursor)
      let knownIDs = Set(myReports.map(\.id))
      myReports += page.items.filter { !knownIDs.contains($0.id) }
      myReportsCursor = page.cursor
      myReportsHasNext = page.hasNext && page.cursor != nil
    } catch {
      handle(error)
    }
  }

  /// 크루장 보고서의 마지막 카드가 보이면 다음 페이지를 받는다.
  func loadMoreLeaderReportsIfNeeded(current report: CrewLeaderReport) async {
    guard leaderReportsHasNext, !isFetchingNext, report.id == leaderReports.last?.id else { return }
    isFetchingNext = true
    defer { isFetchingNext = false }
    do {
      let page = try await crewReportUsecase.fetchJoinedLeaderReports(cursor: leaderReportsCursor)
      let knownIDs = Set(leaderReports.map(\.id))
      leaderReports += page.items.filter { !knownIDs.contains($0.id) }
      leaderReportsCursor = page.cursor
      leaderReportsHasNext = page.hasNext && page.cursor != nil
    } catch {
      handle(error)
    }
  }

  // MARK: - private method

  private func handle(_ error: Error) {
    if error is CancellationError { return }
    if let urlError = error as? URLError, urlError.code == .cancelled { return }
    self.error = error.toMercuryError() ?? MercuryError(.unknown)
  }
}

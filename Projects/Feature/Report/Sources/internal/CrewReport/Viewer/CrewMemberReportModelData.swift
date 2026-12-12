//
//  CrewMemberReportModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

/// 크루원 보고서 보기 (C8-3). 구매 없이 전체를 보고, 아래에 작성자, 대상, 공개 범위를 보여준다.
// 비동기 메서드가 메인 스레드 밖에서 상태를 바꾸면 화면 갱신이 빠질 수 있어 메인 액터에 묶는다.
@MainActor
@Observable
final class CrewMemberReportModelData {
  // MARK: - internal property
  let scheduleID: Int
  let reportID: Int
  private(set) var report: CrewReport?
  private(set) var fileURL: URL?
  var currentPage = 1
  var pageCount = 0
  /// 크루원만 공개 보고서인데 내 보고서를 내지 않았다 (REPORT_LOCKED)
  private(set) var isLocked = false
  var isLoading = false
  var error: Error?

  // MARK: - private property
  private let crewReportUsecase: CrewReportUsecasable

  // MARK: - life cycle
  init(scheduleID: Int, reportID: Int, crewReportUsecase: CrewReportUsecasable) {
    self.scheduleID = scheduleID
    self.reportID = reportID
    self.crewReportUsecase = crewReportUsecase
  }

  // MARK: - internal method

  /// 파일은 한 번 받으면 메모리에 있어 다시 들어와도 주소를 새로 받지 않는다 (보던 쪽이 처음으로 돌아가지 않게).
  func onAppear() async {
    guard fileURL == nil else { return }
    guard await loadFile() else { return }
    if report == nil {
      report = await findReport()
    }
  }

  // MARK: - private method

  /// 볼 수 없는 보고서(REPORT_LOCKED)면 안내 팝업을 띄우도록 표시한다.
  private func loadFile() async -> Bool {
    isLoading = true
    defer { isLoading = false }
    do {
      fileURL = try await crewReportUsecase.fetchViewURL(scheduleId: scheduleID, reportId: reportID).url
      return true
    } catch let serverError as CrewServerError where serverError.code == .reportLocked {
      isLocked = true
      return false
    } catch {
      if !Self.isCancellation(error) {
        self.error = error.toMercuryError() ?? MercuryError(.unknown)
      }
      return false
    }
  }

  /// 작성자, 대상, 공개 범위는 크루의 보고서 탭에서 찾고, 없으면 내가 올린 보고서에서 찾는다.
  /// 찾지 못해도 보고서는 볼 수 있어 오류로 다루지 않는다.
  private func findReport() async -> CrewReport? {
    if let tab = try? await crewReportUsecase.fetchReportTab(scheduleId: scheduleID),
       let report = tab.memberReports.first(where: { $0.id == reportID }) {
      return report
    }
    let mine = try? await crewReportUsecase.fetchMyMemberReports(cursor: nil)
    return mine?.items.first { $0.id == reportID }
  }

  private static func isCancellation(_ error: Error) -> Bool {
    if error is CancellationError { return true }
    if let urlError = error as? URLError, urlError.code == .cancelled { return true }
    return false
  }
}

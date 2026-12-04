//
//  CrewReportViewerModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

/// 크루장 보고서 뷰어 (C8-1). 사기 전에는 앞 n쪽 미리보기와 구매 버튼, 산 뒤나 올린 크루장은 전체.
// 비동기 메서드가 메인 스레드 밖에서 상태를 바꾸면 화면 갱신이 빠질 수 있어 메인 액터에 묶는다.
@MainActor
@Observable
final class CrewReportViewerModelData {
  // MARK: - internal property
  let scheduleID: Int
  let reportID: Int
  let isPreview: Bool
  private(set) var report: CrewLeaderReport?
  private(set) var fileURL: URL?
  var currentPage = 1
  var pageCount = 0
  private(set) var isPurchasing = false
  var isLoading = false
  var error: Error?

  /// 쪽 표시의 전체 쪽 수. 미리보기도 원본 쪽 수를 보여준다 (예: 1 / 12).
  var totalPageCount: Int {
    max(report?.pageCount ?? 0, pageCount)
  }

  /// 미리보기에서만 구매 버튼을 보여준다. 그 사이 샀거나 올린 크루장이면 숨긴다.
  var showsPurchase: Bool {
    guard isPreview, let report else { return false }
    return CrewLeaderReportRoleType(report: report, myUserID: CrewSignedInUser.id).canPurchase
  }

  // MARK: - private property
  private let crewReportUsecase: CrewReportUsecasable

  // MARK: - life cycle
  init(scheduleID: Int, reportID: Int, isPreview: Bool, crewReportUsecase: CrewReportUsecasable) {
    self.scheduleID = scheduleID
    self.reportID = reportID
    self.isPreview = isPreview
    self.crewReportUsecase = crewReportUsecase
  }

  // MARK: - internal method

  /// 보고서(제목, 가격, 쪽 수)와 파일 주소를 함께 받는다.
  /// 파일은 한 번 받으면 메모리에 있어 다시 들어와도 주소를 새로 받지 않는다 (보던 쪽이 처음으로 돌아가지 않게).
  func onAppear() async {
    let showsLoading = report == nil
    if showsLoading { isLoading = true }
    defer { if showsLoading { isLoading = false } }
    do {
      if fileURL == nil {
        async let report = crewReportUsecase.fetchLeaderReport(scheduleId: scheduleID, reportId: reportID)
        async let file = fetchFileURL()
        let (loadedReport, loadedFile) = try await (report, file)
        self.report = loadedReport
        fileURL = loadedFile.url
      } else {
        report = try await crewReportUsecase.fetchLeaderReport(scheduleId: scheduleID, reportId: reportID)
      }
    } catch {
      guard !Self.isCancellation(error) else { return }
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  /// 구매 주문을 만든다. 결제할 주문이면 그 ID 를 돌려준다.
  func purchase() async -> Int? {
    guard showsPurchase, !isPurchasing else { return nil }
    isPurchasing = true
    defer { isPurchasing = false }
    do {
      let purchase = try await crewReportUsecase.purchaseLeaderReport(scheduleId: scheduleID, reportId: reportID)
      guard purchase.status != .paid else {
        await onAppear()
        // 뷰어를 닫고 돌아갈 크루장 보고서 화면도 구매 후로 바뀌게 알린다.
        NotificationCenter.default.post(name: .crewReportDidPurchase, object: reportID)
        return nil
      }
      return purchase.orderId
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
      return nil
    }
  }

  // MARK: - private method

  /// 미리보기는 앞 n쪽만 담긴 파일, 아니면 전체 파일 주소
  private func fetchFileURL() async throws -> CrewReportFileURL {
    if isPreview {
      return try await crewReportUsecase.fetchPreviewURL(scheduleId: scheduleID, reportId: reportID)
    }
    return try await crewReportUsecase.fetchViewURL(scheduleId: scheduleID, reportId: reportID)
  }

  private static func isCancellation(_ error: Error) -> Bool {
    if error is CancellationError { return true }
    if let urlError = error as? URLError, urlError.code == .cancelled { return true }
    return false
  }
}

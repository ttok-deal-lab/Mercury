//
//  CrewLeaderReportModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

/// 크루장 보고서 (C7 크루원 할인가, C7-1 정가, C7-2 올린 크루장 판매 현황, C8 구매 후)
// 비동기 메서드가 메인 스레드 밖에서 상태를 바꾸면 화면 갱신이 빠질 수 있어 메인 액터에 묶는다.
@MainActor
@Observable
final class CrewLeaderReportModelData {
  // MARK: - internal property
  let scheduleID: Int
  let reportID: Int
  private(set) var report: CrewLeaderReport?
  /// 좋아요는 누를 때마다 바뀌어 보고서와 따로 둔다.
  private(set) var likeCount = 0
  private(set) var isLiked = false
  private(set) var isPurchasing = false
  private(set) var isDownloading = false
  var isLoading = false
  var error: Error?
  /// 저장 창에 넘길 파일 (다운로드)
  var exportDocument: CrewReportFileDocument?

  var role: CrewLeaderReportRoleType? {
    report.map { CrewLeaderReportRoleType(report: $0, myUserID: CrewSignedInUser.id) }
  }

  var hasPreview: Bool {
    (report?.previewPageCount ?? 0) > 0
  }

  var shareURL: URL? {
    CrewShareLink.url(scheduleID: scheduleID)
  }

  /// 저장 창의 기본 파일 이름
  var exportFileName: String {
    let name = report?.fileName ?? report?.title ?? "report"
    return name.lowercased().hasSuffix(".pdf") ? String(name.dropLast(4)) : name
  }

  // MARK: - private property
  private let crewReportUsecase: CrewReportUsecasable
  @ObservationIgnored private var isUpdatingLike = false

  // MARK: - life cycle
  init(scheduleID: Int, reportID: Int, crewReportUsecase: CrewReportUsecasable) {
    self.scheduleID = scheduleID
    self.reportID = reportID
    self.crewReportUsecase = crewReportUsecase
  }

  // MARK: - internal method

  /// 들어올 때마다 다시 받는다. 결제를 마치고 돌아오면 구매 후 화면(C8)으로 바뀌어 있어야 한다.
  func onAppear() async {
    let showsLoading = report == nil
    if showsLoading { isLoading = true }
    defer { if showsLoading { isLoading = false } }
    do {
      let report = try await crewReportUsecase.fetchLeaderReport(scheduleId: scheduleID, reportId: reportID)
      self.report = report
      likeCount = report.likeCount
      isLiked = report.isLiked
    } catch {
      guard !Self.isCancellation(error) else { return }
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  /// 구매 주문을 만든다. 결제할 주문이면 그 ID 를, 이미 결제가 끝났으면(0원 등) nil 을 돌려주고 화면을 다시 받는다.
  func purchase() async -> Int? {
    guard role?.canPurchase == true, !isPurchasing else { return nil }
    isPurchasing = true
    defer { isPurchasing = false }
    do {
      let purchase = try await crewReportUsecase.purchaseLeaderReport(scheduleId: scheduleID, reportId: reportID)
      guard purchase.status != .paid else {
        await onAppear()
        return nil
      }
      return purchase.orderId
    } catch {
      // 그 사이 이미 샀으면(중복 구매) 구매 후 화면으로 바꿔 준다.
      await onAppear()
      if report?.isPurchased != true {
        self.error = error.toMercuryError() ?? MercuryError(.unknown)
      }
      return nil
    }
  }

  func toggleLike() async {
    guard !isUpdatingLike else { return }
    isUpdatingLike = true
    defer { isUpdatingLike = false }
    let turnsOn = !isLiked
    do {
      let updated = try await crewReportUsecase.setLike(scheduleId: scheduleID, reportId: reportID, isOn: turnsOn)
      isLiked = turnsOn
      likeCount = updated.likeCount
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  /// 파일을 받아 저장 창을 띄운다.
  func download() async {
    guard !isDownloading else { return }
    isDownloading = true
    defer { isDownloading = false }
    do {
      let data = try await crewReportUsecase.downloadReport(scheduleId: scheduleID, reportId: reportID)
      exportDocument = CrewReportFileDocument(data: data)
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  // MARK: - private method

  private static func isCancellation(_ error: Error) -> Bool {
    if error is CancellationError { return true }
    if let urlError = error as? URLError, urlError.code == .cancelled { return true }
    return false
  }
}

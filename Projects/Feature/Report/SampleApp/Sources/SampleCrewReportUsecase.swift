//
//  SampleCrewReportUsecase.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 샘플앱용 CrewReportUsecasable. 화면을 만드는 story 에서 필요한 응답을 채운다.
final class SampleCrewReportUsecase: CrewReportUsecasable, @unchecked Sendable {
  static let shared = SampleCrewReportUsecase()

  func fetchReportTab(scheduleId: Int) async throws -> CrewReportTab {
    guard let tab = SampleCrewReportSectionFixture.reportTab(scheduleID: scheduleId)
      ?? SampleCrewReportStore.shared.uploadedReportTab(scheduleID: scheduleId) else {
      throw SampleUnavailableError(function: "fetchReportTab")
    }
    return tab
  }

  func fetchLeaderReport(scheduleId: Int, reportId: Int) async throws -> CrewLeaderReport {
    try SampleCrewReportStore.shared.leaderReport(scheduleID: scheduleId, id: reportId)
  }

  func fetchPreviewURL(scheduleId: Int, reportId: Int) async throws -> CrewReportFileURL {
    try SampleCrewReportStore.shared.fileURL(scheduleID: scheduleId, reportID: reportId, isPreview: true)
  }

  func fetchViewURL(scheduleId: Int, reportId: Int) async throws -> CrewReportFileURL {
    try SampleCrewReportStore.shared.fileURL(scheduleID: scheduleId, reportID: reportId, isPreview: false)
  }

  func downloadReport(scheduleId: Int, reportId: Int) async throws -> Data {
    try SampleCrewReportStore.shared.download(scheduleID: scheduleId, reportID: reportId)
  }

  func fetchLeaderReports(salesId: Int) async throws -> [CrewLeaderReport] {
    SamplePropertyCrewFixture.leaderReports(salesID: salesId)
  }

  func fetchMyMemberReports(cursor: Int?) async throws -> CrewCursorPage<CrewReport> {
    try await Task.sleep(for: .milliseconds(300))
    return CrewCursorPage(items: SampleCrewMyReportListFixture.myMemberReports, hasNext: false, cursor: nil)
  }

  func fetchJoinedLeaderReports(cursor: Int?) async throws -> CrewCursorPage<CrewLeaderReport> {
    try await Task.sleep(for: .milliseconds(300))
    return CrewCursorPage(items: SampleCrewMyReportListFixture.joinedLeaderReports, hasNext: false, cursor: nil)
  }

  func uploadMemberReport(_ request: CrewMemberReportUploadRequest) async throws -> CrewReport {
    try await Task.sleep(for: .milliseconds(400))
    return try SampleCrewReportSectionFixture.upload(request)
  }

  func uploadLeaderReport(_ request: CrewLeaderReportUploadRequest) async throws -> CrewReport {
    let report = try await SampleLeaderReportUpload.upload(request)
    SampleCrewReportStore.shared.recordUpload(scheduleID: request.scheduleId, reportID: report.id)
    return report
  }

  func setLike(scheduleId: Int, reportId: Int, isOn: Bool) async throws -> CrewReport {
    try SampleCrewReportStore.shared.setLike(scheduleID: scheduleId, reportID: reportId, isOn: isOn)
  }

  func purchaseLeaderReport(scheduleId: Int, reportId: Int) async throws -> CrewReportPurchase {
    try await SampleCrewReportStore.shared.purchase(scheduleID: scheduleId, reportID: reportId)
  }
}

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
    throw SampleUnavailableError(function: "fetchReportTab")
  }

  func fetchLeaderReport(scheduleId: Int, reportId: Int) async throws -> CrewLeaderReport {
    try SampleCrewReportStore.shared.leaderReport(id: reportId)
  }

  func fetchPreviewURL(scheduleId: Int, reportId: Int) async throws -> CrewReportFileURL {
    try SampleCrewReportStore.shared.fileURL(reportID: reportId, isPreview: true)
  }

  func fetchViewURL(scheduleId: Int, reportId: Int) async throws -> CrewReportFileURL {
    try SampleCrewReportStore.shared.fileURL(reportID: reportId, isPreview: false)
  }

  func downloadReport(scheduleId: Int, reportId: Int) async throws -> Data {
    try SampleCrewReportStore.shared.download(reportID: reportId)
  }

  func fetchLeaderReports(salesId: Int) async throws -> [CrewLeaderReport] {
    SamplePropertyCrewFixture.leaderReports(salesID: salesId)
  }

  func fetchMyMemberReports(cursor: Int?) async throws -> CrewCursorPage<CrewReport> {
    SampleAccountFixture.page(SampleCrewReportFixture.myMemberReports, cursor: cursor)
  }

  func fetchJoinedLeaderReports(cursor: Int?) async throws -> CrewCursorPage<CrewLeaderReport> {
    SampleAccountFixture.page(try SampleCrewReportStore.shared.joinedLeaderReports(), cursor: cursor)
  }

  func uploadMemberReport(_ request: CrewMemberReportUploadRequest) async throws -> CrewReport {
    throw SampleUnavailableError(function: "uploadMemberReport")
  }

  func uploadLeaderReport(_ request: CrewLeaderReportUploadRequest) async throws -> CrewReport {
    try await SampleLeaderReportUpload.upload(request)
  }

  func setLike(scheduleId: Int, reportId: Int, isOn: Bool) async throws -> CrewReport {
    try SampleCrewReportStore.shared.setLike(reportID: reportId, isOn: isOn)
  }

  func purchaseLeaderReport(scheduleId: Int, reportId: Int) async throws -> CrewReportPurchase {
    try await SampleCrewReportStore.shared.purchase(reportID: reportId)
  }
}

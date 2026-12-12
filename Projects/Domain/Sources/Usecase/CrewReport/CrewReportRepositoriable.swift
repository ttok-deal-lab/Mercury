//
//  CrewReportRepositoriable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public protocol CrewReportRepositoriable {
  func fetchReportTab(scheduleId: Int) async throws -> CrewReportTab
  func fetchLeaderReport(scheduleId: Int, reportId: Int) async throws -> CrewLeaderReport
  func fetchPreviewURL(scheduleId: Int, reportId: Int) async throws -> CrewReportFileURL
  func fetchViewURL(scheduleId: Int, reportId: Int) async throws -> CrewReportFileURL
  func downloadReport(scheduleId: Int, reportId: Int) async throws -> Data
  func fetchLeaderReports(salesId: Int) async throws -> [CrewLeaderReport]
  func fetchMyMemberReports(cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewReport>
  func fetchJoinedLeaderReports(cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewLeaderReport>
  func uploadMemberReport(_ request: CrewMemberReportUploadRequest) async throws -> CrewReport
  func uploadLeaderReport(_ request: CrewLeaderReportUploadRequest) async throws -> CrewReport
  func setLike(scheduleId: Int, reportId: Int, isOn: Bool) async throws -> CrewReport
  func purchaseLeaderReport(scheduleId: Int, reportId: Int) async throws -> CrewReportPurchase
}

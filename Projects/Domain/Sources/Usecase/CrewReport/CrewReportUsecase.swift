//
//  CrewReportUsecase.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation

public final class CrewReportUsecase: CrewReportUsecasable {

  /// 스펙 기본값과 같은 페이지 크기
  private let pageSize = 10
  private let titleLength = 1...255
  private let maxPreviewTextLength = 300
  private let repository: CrewReportRepositoriable

  public init(repository: CrewReportRepositoriable) {
    self.repository = repository
  }

  public func fetchReportTab(scheduleId: Int) async throws -> CrewReportTab {
    try await repository.fetchReportTab(scheduleId: scheduleId)
  }

  public func fetchLeaderReport(scheduleId: Int, reportId: Int) async throws -> CrewLeaderReport {
    try await repository.fetchLeaderReport(scheduleId: scheduleId, reportId: reportId)
  }

  public func fetchPreviewURL(scheduleId: Int, reportId: Int) async throws -> CrewReportFileURL {
    try await repository.fetchPreviewURL(scheduleId: scheduleId, reportId: reportId)
  }

  public func fetchViewURL(scheduleId: Int, reportId: Int) async throws -> CrewReportFileURL {
    try await repository.fetchViewURL(scheduleId: scheduleId, reportId: reportId)
  }

  public func downloadReport(scheduleId: Int, reportId: Int) async throws -> Data {
    try await repository.downloadReport(scheduleId: scheduleId, reportId: reportId)
  }

  public func fetchLeaderReports(salesId: Int) async throws -> [CrewLeaderReport] {
    try await repository.fetchLeaderReports(salesId: salesId)
  }

  public func fetchMyMemberReports(cursor: Int?) async throws -> CrewCursorPage<CrewReport> {
    try await repository.fetchMyMemberReports(cursor: cursor, size: pageSize)
  }

  public func fetchJoinedLeaderReports(cursor: Int?) async throws -> CrewCursorPage<CrewLeaderReport> {
    try await repository.fetchJoinedLeaderReports(cursor: cursor, size: pageSize)
  }

  public func uploadMemberReport(_ request: CrewMemberReportUploadRequest) async throws -> CrewReport {
    let title = try validated(title: request.title, file: request.file)
    return try await repository.uploadMemberReport(
      CrewMemberReportUploadRequest(
        scheduleId: request.scheduleId,
        file: request.file,
        title: title,
        propertyId: request.propertyId,
        visibility: request.visibility
      )
    )
  }

  public func uploadLeaderReport(_ request: CrewLeaderReportUploadRequest) async throws -> CrewReport {
    let title = try validated(title: request.title, file: request.file)
    let trimmedPreview = request.previewText?.trimmingCharacters(in: .whitespacesAndNewlines)
    let previewText = trimmedPreview?.isEmpty == false ? trimmedPreview : nil
    guard (previewText?.count ?? 0) <= maxPreviewTextLength else {
      throw MercuryError(.crewInvalidRequest)
    }
    return try await repository.uploadLeaderReport(
      CrewLeaderReportUploadRequest(
        scheduleId: request.scheduleId,
        file: request.file,
        title: title,
        propertyId: request.propertyId,
        previewText: previewText
      )
    )
  }

  public func setLike(scheduleId: Int, reportId: Int, isOn: Bool) async throws -> CrewReport {
    try await repository.setLike(scheduleId: scheduleId, reportId: reportId, isOn: isOn)
  }

  public func purchaseLeaderReport(scheduleId: Int, reportId: Int) async throws -> CrewReportPurchase {
    try await repository.purchaseLeaderReport(scheduleId: scheduleId, reportId: reportId)
  }

  /// 서버에 보내기 전에 걸러 큰 파일을 올렸다가 거절당하는 일을 막는다. 오류는 서버와 같은 코드로 던진다.
  private func validated(title: String, file: CrewAttachmentFile) throws -> String {
    guard file.data.count <= CrewAttachmentFile.maxByteCount else {
      throw CrewServerError(code: .fileTooLarge, statusCode: 413)
    }
    let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
    guard titleLength.contains(trimmed.count) else {
      throw MercuryError(.crewInvalidRequest)
    }
    return trimmed
  }
}

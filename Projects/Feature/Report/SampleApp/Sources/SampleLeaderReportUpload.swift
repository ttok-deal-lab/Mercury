//
//  SampleLeaderReportUpload.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 크루장 보고서 등록(E7) 샘플 응답. 서버 오류를 제목으로 고른다.
/// 제목에 '중복' → 409 REPORT_ALREADY_EXISTS, '대상' → 400 REPORT_TARGET_INVALID, 5MB 초과 파일 → 413 FILE_TOO_LARGE
enum SampleLeaderReportUpload {
  static func upload(_ request: CrewLeaderReportUploadRequest) async throws -> CrewReport {
    try await Task.sleep(for: .milliseconds(400))
    if request.title.contains("중복") {
      throw CrewServerError(code: .reportAlreadyExists, statusCode: 409)
    }
    if request.title.contains("대상") {
      throw CrewServerError(code: .reportTargetInvalid, statusCode: 400)
    }
    if request.file.data.count > CrewAttachmentFile.maxByteCount {
      throw CrewServerError(code: .fileTooLarge, statusCode: 413)
    }
    return CrewReport(
      id: 901,
      crewScheduleId: request.scheduleId,
      crewLeaderUserId: 9,
      userId: 9,
      authorType: nil,
      nickname: nil,
      propertyId: request.propertyId,
      targetName: nil,
      title: request.title,
      previewText: request.previewText,
      description: nil,
      likeCount: 0,
      fileName: request.file.fileName,
      fileSize: request.file.data.count,
      status: .uploaded,
      visibility: .public,
      createdAt: Date(),
      scheduleTitle: nil
    )
  }
}

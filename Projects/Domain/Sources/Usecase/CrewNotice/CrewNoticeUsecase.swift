//
//  CrewNoticeUsecase.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation

public final class CrewNoticeUsecase: CrewNoticeUsecasable {

  /// 스펙 기본값과 같은 페이지 크기
  private let pageSize = 20
  private let contentLength = 1...500
  private let repository: CrewNoticeRepositoriable

  public init(repository: CrewNoticeRepositoriable) {
    self.repository = repository
  }

  public func fetchNotices(scheduleId: Int, cursor: Int?) async throws -> CrewCursorPage<CrewScheduleNotice> {
    try await repository.fetchNotices(scheduleId: scheduleId, cursor: cursor, size: pageSize)
  }

  public func createNotice(scheduleId: Int, content: String) async throws -> CrewScheduleNotice {
    try await repository.createNotice(scheduleId: scheduleId, content: try validated(content))
  }

  public func updateNotice(scheduleId: Int, noticeId: Int, content: String) async throws -> CrewScheduleNotice {
    try await repository.updateNotice(scheduleId: scheduleId, noticeId: noticeId, content: try validated(content))
  }

  public func deleteNotice(scheduleId: Int, noticeId: Int) async throws {
    try await repository.deleteNotice(scheduleId: scheduleId, noticeId: noticeId)
  }

  private func validated(_ content: String) throws -> String {
    let trimmed = content.trimmingCharacters(in: .whitespacesAndNewlines)
    guard contentLength.contains(trimmed.count) else {
      throw MercuryError(.crewInvalidRequest)
    }
    return trimmed
  }
}

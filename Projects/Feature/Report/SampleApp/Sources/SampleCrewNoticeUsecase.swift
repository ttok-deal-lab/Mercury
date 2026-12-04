//
//  SampleCrewNoticeUsecase.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 샘플앱용 CrewNoticeUsecasable. 화면을 만드는 story 에서 필요한 응답을 채운다.
final class SampleCrewNoticeUsecase: CrewNoticeUsecasable, @unchecked Sendable {
  static let shared = SampleCrewNoticeUsecase()

  /// 커서는 다음 페이지의 시작 위치. 볼 수 없는 크루는 서버처럼 403 으로 막는다.
  func fetchNotices(scheduleId: Int, cursor: Int?) async throws -> CrewCursorPage<CrewScheduleNotice> {
    if scheduleId == SampleCrewMemberFixture.noticeForbiddenID {
      throw CrewServerError(code: .unknown, statusCode: 403)
    }
    try await Task.sleep(for: .milliseconds(300))
    // 모집 관리(E6) 샘플 크루와 크루장이 공지를 쓰거나 고친 크루는 그 공지로
    let notices = SampleCrewManageStore.shared.notices(scheduleID: scheduleId)
      ?? SampleCrewMemberFixture.notices(scheduleID: scheduleId)
    let start = min(cursor ?? 0, notices.count)
    let end = min(start + Self.pageSize, notices.count)
    let hasNext = end < notices.count
    return CrewCursorPage(items: Array(notices[start..<end]), hasNext: hasNext, cursor: hasNext ? end : nil)
  }

  private static let pageSize = 10

  /// 서버처럼 앞뒤 공백을 지운 1~500자만 받는다.
  func createNotice(scheduleId: Int, content: String) async throws -> CrewScheduleNotice {
    try await Task.sleep(for: .milliseconds(300))
    return SampleCrewManageStore.shared.createNotice(
      scheduleID: scheduleId,
      content: content.trimmingCharacters(in: .whitespacesAndNewlines),
      fallback: SampleCrewMemberFixture.notices(scheduleID: scheduleId)
    )
  }

  /// 자동 공지는 고칠 수 없다 (400).
  func updateNotice(scheduleId: Int, noticeId: Int, content: String) async throws -> CrewScheduleNotice {
    try await Task.sleep(for: .milliseconds(300))
    return try SampleCrewManageStore.shared.updateNotice(
      scheduleID: scheduleId,
      noticeID: noticeId,
      content: content.trimmingCharacters(in: .whitespacesAndNewlines),
      fallback: SampleCrewMemberFixture.notices(scheduleID: scheduleId)
    )
  }

  func deleteNotice(scheduleId: Int, noticeId: Int) async throws {
    try await Task.sleep(for: .milliseconds(300))
    SampleCrewManageStore.shared.deleteNotice(
      scheduleID: scheduleId,
      noticeID: noticeId,
      fallback: SampleCrewMemberFixture.notices(scheduleID: scheduleId)
    )
  }
}

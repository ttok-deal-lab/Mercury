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

  func fetchNotices(scheduleId: Int, cursor: Int?) async throws -> CrewCursorPage<CrewScheduleNotice> {
    throw SampleUnavailableError(function: "fetchNotices")
  }

  func createNotice(scheduleId: Int, content: String) async throws -> CrewScheduleNotice {
    throw SampleUnavailableError(function: "createNotice")
  }

  func updateNotice(scheduleId: Int, noticeId: Int, content: String) async throws -> CrewScheduleNotice {
    throw SampleUnavailableError(function: "updateNotice")
  }

  func deleteNotice(scheduleId: Int, noticeId: Int) async throws {
    throw SampleUnavailableError(function: "deleteNotice")
  }
}

//
//  SampleCrewCommentUsecase.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 샘플앱용 CrewCommentUsecasable. 화면을 만드는 story 에서 필요한 응답을 채운다.
final class SampleCrewCommentUsecase: CrewCommentUsecasable, @unchecked Sendable {
  static let shared = SampleCrewCommentUsecase()

  func fetchComments(scheduleId: Int, cursor: Int?) async throws -> CrewCursorPage<CrewComment> {
    throw SampleUnavailableError(function: "fetchComments")
  }

  func createComment(scheduleId: Int, content: String, parentCommentId: Int?) async throws -> CrewComment {
    throw SampleUnavailableError(function: "createComment")
  }

  func updateComment(scheduleId: Int, commentId: Int, content: String) async throws -> CrewComment {
    throw SampleUnavailableError(function: "updateComment")
  }

  func deleteComment(scheduleId: Int, commentId: Int) async throws {
    throw SampleUnavailableError(function: "deleteComment")
  }
}

//
//  CrewCommentRepositoriable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public protocol CrewCommentRepositoriable {
  func fetchComments(scheduleId: Int, cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewComment>
  func createComment(scheduleId: Int, content: String, parentCommentId: Int?) async throws -> CrewComment
  func updateComment(scheduleId: Int, commentId: Int, content: String) async throws -> CrewComment
  func deleteComment(scheduleId: Int, commentId: Int) async throws
}

//
//  CrewCommentUsecasable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public protocol CrewCommentUsecasable {
  /// 댓글 목록. 답글은 부모 댓글의 replies 에 들어 있다.
  /// 지운 댓글, 내가 차단한 사용자의 댓글과 그 답글은 서버가 뺀다. 전체 수(답글 포함)는 첫 페이지에만 온다.
  func fetchComments(scheduleId: Int, cursor: Int?) async throws -> CrewCursorPage<CrewComment>
  /// 댓글 작성. parentCommentId 를 주면 답글이고 그 크루의 크루장만 쓸 수 있다.
  /// 크루장이 나를 차단했으면 CrewServerError(.crewBlocked) 로 실패한다.
  func createComment(scheduleId: Int, content: String, parentCommentId: Int?) async throws -> CrewComment
  func updateComment(scheduleId: Int, commentId: Int, content: String) async throws -> CrewComment
  func deleteComment(scheduleId: Int, commentId: Int) async throws
}

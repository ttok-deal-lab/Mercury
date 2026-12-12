//
//  CrewCommentUsecase.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation

public final class CrewCommentUsecase: CrewCommentUsecasable {

  /// 스펙 기본값과 같은 페이지 크기
  private let pageSize = 10
  private let repository: CrewCommentRepositoriable

  public init(repository: CrewCommentRepositoriable) {
    self.repository = repository
  }

  public func fetchComments(scheduleId: Int, cursor: Int?) async throws -> CrewCursorPage<CrewComment> {
    let page = try await repository.fetchComments(scheduleId: scheduleId, cursor: cursor, size: pageSize)
    return CrewCursorPage(
      items: Self.nested(page.items),
      hasNext: page.hasNext,
      cursor: page.cursor,
      totalCount: page.totalCount
    )
  }

  /// 답글이 부모 댓글 안에 들어 있지 않고 같은 줄에 섞여 온 응답도 부모 아래로 모은다.
  /// 같은 페이지에 부모가 없는 답글은 순서를 지켜 그대로 둔다.
  static func nested(_ comments: [CrewComment]) -> [CrewComment] {
    let parentIDs = Set(comments.filter { !$0.isReply }.map(\.id))
    var looseReplies: [Int: [CrewComment]] = [:]
    for comment in comments {
      guard let parentID = comment.parentCommentId, parentIDs.contains(parentID) else { continue }
      looseReplies[parentID, default: []].append(comment)
    }
    guard !looseReplies.isEmpty else { return comments }
    return comments.compactMap { comment in
      if let parentID = comment.parentCommentId, parentIDs.contains(parentID) {
        return nil
      }
      guard let replies = looseReplies[comment.id] else { return comment }
      let knownIDs = Set(comment.replies.map(\.id))
      return comment.replacingReplies(comment.replies + replies.filter { !knownIDs.contains($0.id) })
    }
  }

  public func createComment(scheduleId: Int, content: String, parentCommentId: Int?) async throws -> CrewComment {
    try await repository.createComment(scheduleId: scheduleId, content: try validated(content), parentCommentId: parentCommentId)
  }

  public func updateComment(scheduleId: Int, commentId: Int, content: String) async throws -> CrewComment {
    try await repository.updateComment(scheduleId: scheduleId, commentId: commentId, content: try validated(content))
  }

  public func deleteComment(scheduleId: Int, commentId: Int) async throws {
    try await repository.deleteComment(scheduleId: scheduleId, commentId: commentId)
  }

  private func validated(_ content: String) throws -> String {
    let trimmed = content.trimmingCharacters(in: .whitespacesAndNewlines)
    guard !trimmed.isEmpty else {
      throw MercuryError(.crewInvalidRequest)
    }
    return trimmed
  }
}

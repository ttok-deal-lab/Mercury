//
//  CrewComment.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루 댓글. 답글은 한 단계만 있고 그 크루의 크루장만 쓴다.
public struct CrewComment: Sendable, Identifiable, Equatable {
  public let id: Int
  public let crewScheduleId: Int
  /// 작성자 회원 ID (내 댓글인지, 신고·차단 대상)
  public let userId: Int
  /// 작성자 노출 이름. 크루장 댓글은 크루장 이름, 그 밖에는 닉네임
  public let nickname: String
  public let authorType: CrewCommentAuthorType
  public let content: String
  public let status: CrewCommentStatusType
  /// 답글이면 원 댓글 ID
  public let parentCommentId: Int?
  /// 이 댓글에 달린 답글 (작성순). 답글에는 없다.
  public let replies: [CrewComment]
  public let createdAt: Date?
  public let updatedAt: Date?

  public var isReply: Bool {
    parentCommentId != nil
  }

  /// 답글만 바꾼 사본
  public func replacingReplies(_ replies: [CrewComment]) -> CrewComment {
    CrewComment(
      id: id,
      crewScheduleId: crewScheduleId,
      userId: userId,
      nickname: nickname,
      authorType: authorType,
      content: content,
      status: status,
      parentCommentId: parentCommentId,
      replies: replies,
      createdAt: createdAt,
      updatedAt: updatedAt
    )
  }

  public init(
    id: Int,
    crewScheduleId: Int,
    userId: Int,
    nickname: String,
    authorType: CrewCommentAuthorType,
    content: String,
    status: CrewCommentStatusType,
    parentCommentId: Int?,
    replies: [CrewComment] = [],
    createdAt: Date?,
    updatedAt: Date?
  ) {
    self.id = id
    self.crewScheduleId = crewScheduleId
    self.userId = userId
    self.nickname = nickname
    self.authorType = authorType
    self.content = content
    self.status = status
    self.parentCommentId = parentCommentId
    self.replies = replies
    self.createdAt = createdAt
    self.updatedAt = updatedAt
  }
}

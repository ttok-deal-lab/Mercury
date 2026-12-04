//
//  CrewCommentRowView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 일반 댓글 한 개와 그 아래 크루장 답글 (B1, B1-3, E6-7)
struct CrewCommentRowView: View {

  let comment: CrewComment
  let context: CrewCommentViewerContext
  /// 메뉴가 열린 댓글 ID (일반 댓글이나 답글)
  let menuCommentID: Int?
  /// 크루장의 댓글 전체 화면에서만 '답글 달기' 를 보여준다.
  var showsReplyAction = false
  /// 지금 답글을 쓰고 있는 댓글이면 '답글 달기' 를 파랗게
  var isReplyTarget = false
  let onMore: (CrewComment) -> Void
  var onReply: (CrewComment) -> Void = { _ in }

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      header()

      CrewCommentContentTextView(comment: comment, font: .bodyMediumMedium)
        .padding(.top, 8)

      if showsReplyAction, context.canReply(to: comment) {
        Button {
          onReply(comment)
        } label: {
          Text(L10n.crewCommentReply)
            .fonts(.bodyMiniMedium)
            .foregroundStyle(isReplyTarget ? Asset.Colors.primary.color : Asset.Colors.neutralSubtler.color)
            .padding(.vertical, 4)
            .contentShape(Rectangle())
        }
        .padding(.top, 6)
      }

      ForEach(comment.replies) { reply in
        CrewCommentReplyRowView(
          reply: reply,
          showsMore: !context.menuItems(for: reply).isEmpty,
          isMenuOpen: menuCommentID == reply.id,
          onMore: { onMore(reply) }
        )
        .padding(.top, 14)
      }
    }
  }

  // MARK: - private method

  private func header() -> some View {
    HStack(spacing: 8) {
      Text(comment.nickname)
        .fonts(.bodyMiniMedium)
        .foregroundStyle(Asset.Colors.neutral.color)
        .lineLimit(1)

      if let createdAt = comment.createdAt {
        Text(CrewFormat.relativeTime(createdAt))
          .fonts(.bodyMiniMedium)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
          .lineLimit(1)
      }

      CrewCommentAuthorLabelView(authorType: comment.authorType)
        .padding(.leading, 4)

      Spacer(minLength: 0)

      if !context.menuItems(for: comment).isEmpty {
        CrewCommentMoreButtonView(isMenuOpen: menuCommentID == comment.id) {
          onMore(comment)
        }
        .padding(.vertical, -6)
        .padding(.trailing, -8)
      }
    }
    .frame(minHeight: 20)
  }
}

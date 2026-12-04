//
//  CrewCommentReplyRowView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 크루장 답글. 원 댓글 아래 회색 상자로 들여 쓴다.
struct CrewCommentReplyRowView: View {

  let reply: CrewComment
  let showsMore: Bool
  let isMenuOpen: Bool
  let onMore: () -> Void

  var body: some View {
    CrewReplyBoxView(
      name: reply.nickname,
      authorType: reply.authorType,
      content: content,
      isContentMuted: reply.status != .active
    ) {
      if showsMore {
        CrewCommentMoreButtonView(isMenuOpen: isMenuOpen, action: onMore)
          .padding(.top, -6)
          .padding(.trailing, -8)
      }
    }
  }

  /// 지운 답글, 가려진 답글은 서버가 빈 글로 보내 안내 문구로 바꾼다.
  private var content: String {
    switch reply.status {
    case .active: reply.content
    case .deleted: L10n.crewCommentDeleted
    case .hidden: L10n.crewCommentHidden
    }
  }
}

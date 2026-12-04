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
    HStack(alignment: .top, spacing: 16) {
      Asset.Images.person.image
        .renderingMode(.template)
        .resizable()
        .scaledToFit()
        .foregroundStyle(Asset.Colors.neutralWhite.color)
        .padding(7)
        .frame(width: 32, height: 32)
        .background(Asset.Colors.neutralMuted.color)
        .clipShape(Circle())

      VStack(alignment: .leading, spacing: 4) {
        HStack(spacing: 12) {
          Text(reply.nickname)
            .fonts(.bodyMiniBold)
            .foregroundStyle(Asset.Colors.neutral.color)
            .lineLimit(1)

          CrewCommentAuthorLabelView(authorType: reply.authorType)
        }
        .frame(minHeight: 20)

        CrewCommentContentTextView(comment: reply, font: .bodyMiniMedium)
      }

      if showsMore {
        CrewCommentMoreButtonView(isMenuOpen: isMenuOpen, action: onMore)
          .padding(.top, -6)
          .padding(.trailing, -8)
      }
    }
    .padding(.leading, 20)
    .padding(.trailing, 16)
    .padding(.vertical, 12)
    .frame(maxWidth: .infinity, alignment: .leading)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 8))
  }
}

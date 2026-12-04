//
//  CrewReplyBoxView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 크루장 답글 상자. 원 글 아래 회색 상자로 들여 쓴다 (댓글 B1-3, 리뷰 B2-2).
struct CrewReplyBoxView<Trailing: View>: View {

  let name: String
  let authorType: CrewUserType
  let content: String
  /// 지운 글, 가려진 글 안내처럼 흐리게 보여줄 때
  var isContentMuted = false
  @ViewBuilder var trailing: () -> Trailing

  var body: some View {
    HStack(alignment: .top, spacing: 16) {
      CrewAvatarView(size: 32)

      VStack(alignment: .leading, spacing: 4) {
        HStack(spacing: 12) {
          Text(name)
            .fonts(.bodyMiniBold)
            .foregroundStyle(Asset.Colors.neutral.color)
            .lineLimit(1)

          CrewAuthorLabelView(authorType: authorType)
        }
        .frame(minHeight: 20)

        Text(content)
          .fonts(.bodyMiniMedium)
          .foregroundStyle(isContentMuted ? Asset.Colors.neutralSubtle.color : Asset.Colors.neutral.color)
          .frame(maxWidth: .infinity, alignment: .leading)
          .fixedSize(horizontal: false, vertical: true)
      }

      trailing()
    }
    .padding(.leading, 20)
    .padding(.trailing, 16)
    .padding(.vertical, 12)
    .frame(maxWidth: .infinity, alignment: .leading)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 8))
  }
}

extension CrewReplyBoxView where Trailing == EmptyView {
  init(name: String, authorType: CrewUserType, content: String, isContentMuted: Bool = false) {
    self.init(name: name, authorType: authorType, content: content, isContentMuted: isContentMuted) {
      EmptyView()
    }
  }
}

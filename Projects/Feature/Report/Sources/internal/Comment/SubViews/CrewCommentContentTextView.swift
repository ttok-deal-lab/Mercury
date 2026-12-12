//
//  CrewCommentContentTextView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 댓글 본문. 지운 댓글과 신고로 가려진 댓글은 서버가 빈 글로 보내 안내 문구로 바꿔 보여준다.
struct CrewCommentContentTextView: View {

  let comment: CrewComment
  let font: MercuryFont

  var body: some View {
    switch comment.status {
    case .active:
      Text(comment.content)
        .fonts(font)
        .foregroundStyle(Asset.Colors.neutral.color)
        .frame(maxWidth: .infinity, alignment: .leading)
        .fixedSize(horizontal: false, vertical: true)
    case .deleted, .hidden:
      Text(comment.status == .deleted ? L10n.crewCommentDeleted : L10n.crewCommentHidden)
        .fonts(font)
        .foregroundStyle(Asset.Colors.neutralSubtle.color)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
  }
}

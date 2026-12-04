//
//  CrewDetailCommentSectionView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 댓글. 입력 칸을 누르면 댓글 전체 화면에서 쓴다.
struct CrewDetailCommentSectionView: View {

  let onWrite: () -> Void

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      CrewDetailSectionHeaderView(title: L10n.crewDetailTabComment)

      Button(action: onWrite) {
        Text(L10n.crewDetailCommentPlaceholder)
          .fonts(.bodyMediumMedium)
          .foregroundStyle(Asset.Colors.neutralMuted.color)
          .frame(maxWidth: .infinity, alignment: .leading)
          .padding(.horizontal, 16)
          .frame(height: 46)
          .background(Asset.Colors.neutralLight.color)
          .clipShape(RoundedRectangle(cornerRadius: 8))
      }
    }
    .padding(.horizontal, 20)
    .padding(.bottom, 24)
  }
}

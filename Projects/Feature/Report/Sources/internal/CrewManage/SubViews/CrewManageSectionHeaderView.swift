//
//  CrewManageSectionHeaderView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 모집 관리 섹션 제목 (Bold 18). onSeeAll 이 있으면 오른쪽에 '전체보기'
struct CrewManageSectionHeaderView: View {

  let title: String
  var onSeeAll: (() -> Void)?

  var body: some View {
    HStack(alignment: .firstTextBaseline) {
      Text(title)
        .fonts(.titleMediumBold)
        .foregroundStyle(Asset.Colors.neutral.color)

      Spacer(minLength: 8)

      if let onSeeAll {
        Button(action: onSeeAll) {
          Text(L10n.crewCommentViewAll)
            .fonts(.bodyMicroRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
        }
      }
    }
  }
}

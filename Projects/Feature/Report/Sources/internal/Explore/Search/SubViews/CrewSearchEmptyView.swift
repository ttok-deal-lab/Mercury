//
//  CrewSearchEmptyView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 검색 결과 없음 (A10). 모집예정 크루를 아직 포함하지 않았으면 포함해서 다시 찾는 버튼을 보여준다.
struct CrewSearchEmptyView: View {

  let showsUpcomingButton: Bool
  let onShowUpcoming: () -> Void

  var body: some View {
    VStack(spacing: .zero) {
      Asset.Images.infoLine.image
        .renderingMode(.template)
        .resizable()
        .frame(width: 48, height: 48)
        .foregroundStyle(Asset.Colors.neutralMuted.color)
        .padding(.bottom, 16)

      Text(L10n.crewSearchEmptyTitle)
        .fonts(.bodyMediumBold)
        .foregroundStyle(Asset.Colors.neutral.color)
        .padding(.bottom, 4)

      Text(L10n.crewSearchEmptyDesc)
        .fonts(.bodySmallMedium)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
        .multilineTextAlignment(.center)

      if showsUpcomingButton {
        CrewButtonView(
          title: L10n.crewSearchShowUpcoming,
          style: .secondary,
          size: .small,
          isFullWidth: false,
          action: onShowUpcoming
        )
        .padding(.top, 20)
      }
    }
    .frame(maxWidth: .infinity)
    .padding(.horizontal, 20)
  }
}

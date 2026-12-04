//
//  CrewLeaderProfileTileView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 크루장 프로필 숫자 칸 (진행 크루, 리뷰, 평점)
struct CrewLeaderProfileTileView: View {

  let title: String
  let value: String

  var body: some View {
    VStack(spacing: 6) {
      Text(title)
        .fonts(.bodySmallMedium)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)

      Text(value)
        .fonts(.titleMediumBold)
        .foregroundStyle(Asset.Colors.neutral.color)
    }
    .lineLimit(1)
    .frame(maxWidth: .infinity)
    .frame(height: 70)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 8))
  }
}

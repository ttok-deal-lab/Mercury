//
//  CrewReportLikeButtonView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 좋아요 (C8). 누를 때마다 켜고 끈다.
struct CrewReportLikeButtonView: View {

  let isLiked: Bool
  let likeCount: Int
  let action: () -> Void

  var body: some View {
    Button(action: action) {
      HStack(spacing: 6) {
        Image(systemName: isLiked ? "heart.fill" : "heart")
          .font(.system(size: 13, weight: .semibold))
          .foregroundStyle(isLiked ? Asset.Colors.primary.color : Asset.Colors.neutral.color)

        Text(L10n.crewPropertyReportLike(CrewFormat.decimal(likeCount)))
          .fonts(.bodySmallRegular)
          .foregroundStyle(Asset.Colors.neutral.color)
      }
      .padding(.horizontal, 16)
      .frame(height: 35)
      .background(Asset.Colors.neutralWhite.color)
      .clipShape(RoundedRectangle(cornerRadius: 8))
      .overlay {
        RoundedRectangle(cornerRadius: 8)
          .stroke(isLiked ? Asset.Colors.primary.color : Asset.Colors.gray150.color, lineWidth: 1)
      }
    }
  }
}

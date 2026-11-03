//
//  CrewLeaderCenterProfileView.swift
//  Report
//
//  Created by 최수훈 on 11/2/26.
//

import SwiftUI

import UIComponent

/// 크루장 센터 상단 크루장 행. 프로필 이미지는 서버에 없어(#324) 기본 아바타를 쓴다.
struct CrewLeaderCenterProfileView: View {

  let name: String
  let ratingText: String
  let reviewCount: Int
  let activeCount: Int
  let onEditProfile: () -> Void

  var body: some View {
    HStack(spacing: 12) {
      Asset.Images.person.image
        .renderingMode(.template)
        .resizable()
        .scaledToFit()
        .foregroundStyle(Asset.Colors.neutralWhite.color)
        .padding(14)
        .frame(width: 56, height: 56)
        .background(Asset.Colors.neutralMuted.color)
        .clipShape(Circle())

      VStack(alignment: .leading, spacing: 4) {
        Text(name)
          .fonts(.bodyMediumBold)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)

        HStack(spacing: 6) {
          Text(ratingText)
            .foregroundStyle(Asset.Colors.neutral.color)
          Text(L10n.reportLeaderCenterReviewCount(reviewCount))
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
          Text(L10n.reportLeaderCenterActiveCount(activeCount))
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
        }
        .fonts(.bodyMiniRegular)
        .lineLimit(1)
      }

      Spacer()

      Button {
        onEditProfile()
      } label: {
        Text(L10n.reportLeaderCenterEditProfile)
          .fonts(.bodySmallMedium)
          .foregroundStyle(Asset.Colors.neutral.color)
          .padding(.horizontal, 12)
          .frame(height: 36)
          .background(Asset.Colors.neutralWeak.color)
          .clipShape(RoundedRectangle(cornerRadius: 8))
      }
    }
    .padding(.horizontal, 20)
    .padding(.vertical, 20)
  }
}

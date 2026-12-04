//
//  CrewLeaderCenterProfileView.swift
//  Report
//
//  Created by 최수훈 on 11/2/26.
//

import SwiftUI

import UIComponent

/// 크루장 센터 위쪽 크루장 행: 사진, 이름, 평점과 진행 크루, '프로필 수정'
struct CrewLeaderCenterProfileView: View {

  let name: String
  let imageURL: URL?
  let ratingText: String
  let activeCount: Int
  /// 크루장 행(사진, 이름) → 내 크루장 프로필(B2)
  let onTapProfile: () -> Void
  let onEditProfile: () -> Void

  var body: some View {
    HStack(spacing: 12) {
      profile
        .contentShape(Rectangle())
        .onTapGesture(perform: onTapProfile)

      Spacer()

      CrewButtonView(
        title: L10n.reportLeaderCenterEditProfile,
        style: .secondary,
        size: .small,
        isFullWidth: false,
        action: onEditProfile
      )
    }
    .padding(.horizontal, 20)
    .padding(.vertical, 20)
  }

  // MARK: - private method

  private var profile: some View {
    HStack(spacing: 12) {
      CachedAsyncImage(url: imageURL) { image in
        image
          .resizable()
          .scaledToFill()
      } placeholder: {
        Asset.Images.person.image
          .renderingMode(.template)
          .resizable()
          .scaledToFit()
          .foregroundStyle(Asset.Colors.neutralWhite.color)
          .padding(12)
          .background(Asset.Colors.neutralMuted.color)
      }
      .frame(width: 48, height: 48)
      .clipShape(Circle())

      VStack(alignment: .leading, spacing: 4) {
        Text(name)
          .fonts(.bodyMediumBold)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)

        HStack(spacing: 10) {
          Text(ratingText)
            .fonts(.bodyMicroMedium)
            .foregroundStyle(Asset.Colors.neutral.color)
          Text(L10n.reportLeaderCenterActiveCount(activeCount))
            .fonts(.bodyMicroRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
        }
        .lineLimit(1)
      }
    }
  }
}

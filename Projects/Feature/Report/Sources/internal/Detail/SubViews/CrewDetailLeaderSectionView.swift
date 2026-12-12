//
//  CrewDetailLeaderSectionView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 크루장: 프로필 행(누르면 크루장 프로필)과 크루를 만들 때 남긴 소개
struct CrewDetailLeaderSectionView: View {

  let leader: CrewLeaderSummary?
  let intro: String?
  let onSelectLeader: () -> Void

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      CrewDetailSectionHeaderView(title: L10n.crewDetailLeader)

      if let leader {
        Button(action: onSelectLeader) {
          leaderRow(leader)
        }
      }

      if let intro, !intro.isEmpty {
        Text(intro)
          // fonts 가 안쪽에서 줄 간격을 정하므로 그보다 안쪽에 둬야 피그마 줄 간격 24 가 된다.
          .lineSpacing(7)
          .fonts(.bodyMiniRegular)
          .foregroundStyle(Asset.Colors.neutral.color)
          .frame(maxWidth: .infinity, alignment: .leading)
          .padding(.top, leader == nil ? 0 : 20)
      }
    }
    .padding(.horizontal, 20)
    .padding(.bottom, 24)
  }

  // MARK: - private method

  private func leaderRow(_ leader: CrewLeaderSummary) -> some View {
    HStack(spacing: 12) {
      CachedAsyncImage(url: leader.profileImageURL) { image in
        image
          .resizable()
          .scaledToFill()
      } placeholder: {
        Asset.Images.person.image
          .renderingMode(.template)
          .resizable()
          .scaledToFit()
          .foregroundStyle(Asset.Colors.neutralSubtle.color)
          .padding(12)
          .background(Asset.Colors.neutralWeak.color)
      }
      .frame(width: 56, height: 56)
      .clipShape(Circle())

      VStack(alignment: .leading, spacing: 4) {
        Text(leader.leaderName)
          .fonts(.bodyMediumBold)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)

        // 첫 항목만 한 단계 진하게, 나머지는 간격으로 나눈다.
        HStack(spacing: 10) {
          ForEach(Array(stats(leader).enumerated()), id: \.offset) { index, stat in
            Text(stat)
              .fonts(index == 0 ? .bodyMiniMedium : .bodyMiniRegular)
              .foregroundStyle(index == 0 ? Asset.Colors.neutral.color : Asset.Colors.neutralSubtler.color)
          }
        }
        .lineLimit(1)
      }

      Spacer(minLength: 0)

      Asset.Images.arrowRightNoShaft.image
        .renderingMode(.template)
        .resizable()
        .scaledToFit()
        .frame(width: 16, height: 16)
        .foregroundStyle(Asset.Colors.neutralMuted.color)
    }
    .contentShape(Rectangle())
  }

  /// 예) ★ 4.8, 리뷰 12, 진행 크루 8. 리뷰가 없으면 평점 대신 '신규'
  private func stats(_ leader: CrewLeaderSummary) -> [String] {
    var stats: [String] = []
    if leader.reviewCount > 0 {
      stats.append(CrewFormat.rating(leader.averageRating))
      stats.append(L10n.reportLeaderCenterReviewCount(leader.reviewCount))
    } else {
      stats.append(L10n.reportCrewListLeaderNew)
    }
    if let crewCount = leader.crewCount {
      stats.append(L10n.reportLeaderCenterActiveCount(crewCount))
    }
    return stats
  }
}

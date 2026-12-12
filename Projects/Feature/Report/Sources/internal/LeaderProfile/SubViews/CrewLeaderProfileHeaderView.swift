//
//  CrewLeaderProfileHeaderView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 크루장 프로필 위쪽: 사진, 이름, 지역과 투자 경력, 숫자 칸 3개, 소개, SNS 버튼
struct CrewLeaderProfileHeaderView: View {

  let leader: CrewLeaderInfo
  let onOpenLink: (CrewSnsLink) -> Void

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      HStack(spacing: 16) {
        CrewAvatarView(url: leader.profileImageURL, size: 64)

        VStack(alignment: .leading, spacing: 8) {
          Text(leader.name ?? "")
            .fonts(.titleLargeBold)
            .foregroundStyle(Asset.Colors.neutral.color)
            .lineLimit(1)

          subtitle()
        }
      }
      .padding(.top, 16)

      HStack(spacing: 8) {
        CrewLeaderProfileTileView(title: L10n.crewLeaderPublicCrewCount, value: "\(leader.crewCount ?? 0)")
        CrewLeaderProfileTileView(title: L10n.crewLeaderPublicReview, value: "\(leader.reviewCount ?? 0)")
        CrewLeaderProfileTileView(title: L10n.crewLeaderPublicRating, value: ratingText)
      }
      .padding(.top, 20)

      if let introduction = leader.introduction?.trimmedOrNil {
        // 줄 간격 24 (피그마). fonts 가 정하는 줄 간격보다 안쪽에 두어야 적용된다.
        Text(introduction)
          .lineSpacing(7)
          .fonts(.bodyMiniRegular)
          .foregroundStyle(Asset.Colors.neutral.color)
          .frame(maxWidth: .infinity, alignment: .leading)
          .fixedSize(horizontal: false, vertical: true)
          .padding(.top, 22)
      }

      if !leader.links.isEmpty {
        CrewFlowLayout(spacing: 8, lineSpacing: 8) {
          ForEach(leader.links, id: \.self) { link in
            CrewLeaderSnsButtonView(link: link) {
              onOpenLink(link)
            }
          }
        }
        .padding(.top, 20)
      }
    }
    .padding(.horizontal, 20)
    .padding(.bottom, 24)
  }

  // MARK: - private method

  /// 예) 서울 관악구, 동작구   투자 7년차 — 지역은 진하게, 경력은 흐리게
  @ViewBuilder
  private func subtitle() -> some View {
    let region = leader.activityRegion?.trimmedOrNil
    let years = leader.investmentYears.map { L10n.crewLeaderPublicYears($0) }
    if region != nil || years != nil {
      HStack(spacing: 12) {
        if let region {
          Text(region)
            .foregroundStyle(Asset.Colors.neutral.color)
        }
        if let years {
          Text(years)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
        }
      }
      .fonts(.bodyMiniMedium)
      .lineLimit(1)
    }
  }

  /// 리뷰가 없으면 평점 대신 '신규' (크루 카드와 같은 규칙)
  private var ratingText: String {
    guard let reviewCount = leader.reviewCount, reviewCount > 0, let averageRating = leader.averageRating else {
      return L10n.reportCrewListLeaderNew
    }
    return String(format: "%.1f", averageRating)
  }
}

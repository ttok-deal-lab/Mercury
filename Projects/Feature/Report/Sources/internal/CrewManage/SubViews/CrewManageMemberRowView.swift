//
//  CrewManageMemberRowView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 크루원 한 줄 (높이 40): 아바타, 닉네임(Regular 16), 인원(Medium 14) + 상태 문구(Regular 14 회색), 오른쪽 작은 라벨
struct CrewManageMemberRowView: View {

  let item: CrewManageMemberItem

  var body: some View {
    HStack(spacing: 12) {
      avatar()

      VStack(alignment: .leading, spacing: 4) {
        Text(item.name)
          .fonts(.bodyMediumRegular)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)

        HStack(spacing: 10) {
          Text(item.countText)
            .fonts(.bodyMiniMedium)
            .foregroundStyle(Asset.Colors.neutral.color)

          detail()
        }
      }

      Spacer(minLength: 8)

      if let badge = item.badge {
        CrewStatusLabelView(title: badge.title, tone: badge.tone)
      }
    }
    .frame(minHeight: 40)
  }

  // MARK: - private method

  private func avatar() -> some View {
    Asset.Images.person.image
      .renderingMode(.template)
      .resizable()
      .scaledToFit()
      .foregroundStyle(Asset.Colors.neutralWhite.color)
      .padding(9)
      .frame(width: 40, height: 40)
      .background(Asset.Colors.neutralMuted.color)
      .clipShape(Circle())
  }

  @ViewBuilder
  private func detail() -> some View {
    switch item.detail {
    case .none:
      EmptyView()
    case .text(let text):
      detailText(text)
    case .paymentDue(let dueAt):
      TimelineView(.periodic(from: .now, by: 1)) { context in
        detailText(CrewFormat.remainingTime(until: dueAt, now: context.date))
          .monospacedDigit()
      }
    }
  }

  private func detailText(_ text: String) -> some View {
    Text(text)
      .fonts(.bodyMiniRegular)
      .foregroundStyle(Asset.Colors.neutralSubtler.color)
      .lineLimit(1)
  }
}

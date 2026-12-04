//
//  BlockedUserRowView.swift
//  Setting
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 차단한 사용자 한 줄: 기본 프로필, 닉네임, 차단한 날짜, 차단 해제 버튼
struct BlockedUserRowView: View {
  let user: CrewUserBlock
  let isUnblocking: Bool
  let onUnblock: () -> Void

  var body: some View {
    HStack(spacing: 12) {
      Asset.Images.person.image
        .resizable()
        .renderingMode(.template)
        .foregroundStyle(Asset.Colors.neutralWhite.color)
        .frame(width: 24, height: 24)
        .frame(width: 40, height: 40)
        .background(Asset.Colors.neutralMuted.color)
        .clipShape(Circle())

      VStack(alignment: .leading, spacing: 0) {
        Text(user.nickname ?? L10n.crewBlockedUnknown)
          .fonts(.bodyMediumRegular)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)
        if let blockedAt = user.blockedAt {
          Text(L10n.crewBlockedDate(BlockedUserDateFormat.shortDate(blockedAt)))
            .fonts(.bodyMiniRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
        }
      }

      Spacer(minLength: 8)

      Button(action: onUnblock) {
        Text(L10n.crewBlockedUnblock)
          .fonts(.bodySmallRegular)
          .foregroundStyle(Asset.Colors.neutral.color)
          .padding(.horizontal, 14)
          .frame(height: 36)
          .background(Asset.Colors.neutralWeak.color)
          .clipShape(RoundedRectangle(cornerRadius: 8))
      }
      .buttonStyle(.plain)
      .disabled(isUnblocking)
    }
    .padding(.vertical, 11)
  }
}

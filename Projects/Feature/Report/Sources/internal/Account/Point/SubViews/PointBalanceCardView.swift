//
//  PointBalanceCardView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 보유 포인트와 사용 안내 3줄. 30일 안에 소멸할 포인트가 있으면 금액 아래에 알린다.
struct PointBalanceCardView: View {
  let balance: CrewPointBalance?

  var body: some View {
    VStack(alignment: .leading, spacing: 0) {
      Text(L10n.crewPointBalance)
        .fonts(.bodyMiniRegular)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)

      Text(CrewFormat.point(balance?.balance ?? 0))
        .fonts(.headingSmallBold)
        .foregroundStyle(Asset.Colors.neutralContrast.color)
        .padding(.top, 4)
        // 받기 전에는 0P 가 잠깐 보이지 않게 자리만 둔다.
        .opacity(balance == nil ? 0 : 1)

      if let balance, balance.expiringSoonAmount > 0, let expiresAt = balance.expiringSoonAt {
        Text(L10n.crewPointExpiringSoon(CrewFormat.point(balance.expiringSoonAmount), CrewFormat.shortDate(expiresAt)))
          .fonts(.bodyMicroMedium)
          .foregroundStyle(Asset.Colors.critical.color)
          .padding(.top, 2)
      }

      VStack(alignment: .leading, spacing: 2) {
        Text(L10n.crewPointGuideRate)
        Text(L10n.crewPointGuideValidity)
        Text(L10n.crewPointGuideAlert)
      }
      .fonts(.bodyMicroRegular)
      .foregroundStyle(Asset.Colors.neutralSubtler.color)
      .padding(.top, 6)
    }
    .padding(.top, 18)
    .padding(.bottom, 12)
    .padding(.horizontal, 16)
    .frame(maxWidth: .infinity, alignment: .leading)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 12))
  }
}

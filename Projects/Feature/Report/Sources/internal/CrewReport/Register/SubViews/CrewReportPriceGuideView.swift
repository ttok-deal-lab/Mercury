//
//  CrewReportPriceGuideView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 판매 가격 안내 (고정): 정가, 크루원 할인가, 크루장 정산 비율
struct CrewReportPriceGuideView: View {
  var body: some View {
    VStack(spacing: 0) {
      HStack {
        Text(L10n.crewPurchasePriceList)
          .fonts(.bodySmallRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
        Spacer(minLength: 8)
        Text(CrewFormat.won(CrewLeaderReportRegisterModelData.listPrice))
          .fonts(.titleMediumBold)
          .foregroundStyle(Asset.Colors.neutral.color)
      }
      .padding(.horizontal, 16)
      .frame(height: 56)
      .background(.white)

      VStack(spacing: 12) {
        HStack {
          Text(L10n.crewPurchasePriceMember)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
          Spacer(minLength: 8)
          Text(CrewFormat.won(CrewLeaderReportRegisterModelData.memberPrice))
            .fonts(.bodySmallBold)
            .foregroundStyle(Asset.Colors.neutral.color)
        }
        HStack {
          Text(L10n.crewReportRegisterSettlement)
          Spacer(minLength: 8)
          Text(L10n.crewReportRegisterSettlementRate)
        }
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
      }
      .fonts(.bodySmallRegular)
      .padding(.horizontal, 16)
      .padding(.vertical, 16)
      .frame(maxWidth: .infinity)
      .background(Asset.Colors.neutralLight.color)
    }
    .clipShape(RoundedRectangle(cornerRadius: 8))
    .overlay {
      RoundedRectangle(cornerRadius: 8)
        .stroke(Asset.Colors.gray150.color, lineWidth: 1)
    }
  }
}

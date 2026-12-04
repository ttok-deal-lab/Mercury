//
//  CrewLeaderReportSalesBoxView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 올린 크루장의 판매 현황 (C7-2): 판매 금액, 크루원 할인가·정가 건수, 정산 예정 금액
struct CrewLeaderReportSalesBoxView: View {

  let sales: CrewReportSales

  var body: some View {
    VStack(spacing: .zero) {
      HStack(alignment: .firstTextBaseline, spacing: 16) {
        Text(L10n.crewLeaderReportSalesAmount)
          .fonts(.bodySmallRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)

        Spacer(minLength: 0)

        Text(CrewFormat.won(sales.salesAmount))
          .fonts(.titleMediumBold)
          .foregroundStyle(Asset.Colors.neutral.color)
      }
      .padding(16)

      VStack(spacing: 12) {
        row(label: L10n.crewPurchasePriceMember, value: L10n.crewLeaderReportCount(CrewFormat.decimal(sales.memberPriceCount)))
        row(label: L10n.crewPurchasePriceList, value: L10n.crewLeaderReportCount(CrewFormat.decimal(sales.listPriceCount)))
        row(label: L10n.crewSettlementExpected, value: CrewFormat.won(sales.expectedPayout), isEmphasized: true)
      }
      .padding(16)
      .background(Asset.Colors.neutralLight.color)
    }
    .background(Asset.Colors.neutralWhite.color)
    .clipShape(RoundedRectangle(cornerRadius: 12))
    .overlay {
      RoundedRectangle(cornerRadius: 12)
        .stroke(Asset.Colors.gray150.color, lineWidth: 1)
    }
  }

  private func row(label: String, value: String, isEmphasized: Bool = false) -> some View {
    HStack(alignment: .firstTextBaseline, spacing: 16) {
      Text(label)
        .fonts(.bodySmallRegular)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)

      Spacer(minLength: 0)

      Text(value)
        .fonts(isEmphasized ? .bodySmallBold : .bodySmallRegular)
        .foregroundStyle(isEmphasized ? Asset.Colors.neutral.color : Asset.Colors.neutralSubtler.color)
    }
  }
}

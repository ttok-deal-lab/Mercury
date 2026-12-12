//
//  CrewLeaderReportPriceBoxView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 사기 전 가격 (C7 크루원 할인가와 정가 대비 아낀 금액, C7-1 정가)
struct CrewLeaderReportPriceBoxView: View {

  let report: CrewLeaderReport

  var body: some View {
    VStack(alignment: .trailing, spacing: 6) {
      HStack(alignment: .firstTextBaseline, spacing: 16) {
        Text(report.isMemberPriceApplied ? L10n.crewPurchasePriceMember : L10n.crewPurchasePriceList)
          .fonts(.bodySmallRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)

        Spacer(minLength: 0)

        Text(CrewFormat.won(report.applicablePrice))
          .fonts(.titleMediumBold)
          .foregroundStyle(Asset.Colors.neutral.color)
      }

      if report.isMemberPriceApplied {
        // 피그마는 12 지만 글꼴 토큰에 12 가 없어 크루 상세 가격 상자와 같은 13 으로 둔다.
        Text(discountText)
          .fonts(.bodyMicroRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
          .multilineTextAlignment(.trailing)
      }
    }
    .padding(16)
    .frame(maxWidth: .infinity)
    .background(Asset.Colors.neutralWhite.color)
    .clipShape(RoundedRectangle(cornerRadius: 12))
    .overlay {
      RoundedRectangle(cornerRadius: 12)
        .stroke(Asset.Colors.gray150.color, lineWidth: 1)
    }
  }

  /// 예) 정가 19,900원보다 10,000원 저렴해요. — 아낀 금액만 파랗게
  private var discountText: AttributedString {
    let saving = CrewFormat.won(report.price - report.applicablePrice)
    var text = AttributedString(L10n.crewLeaderReportDiscount(CrewFormat.won(report.price), saving))
    if let range = text.range(of: saving, options: .backwards) {
      text[range].foregroundColor = Asset.Colors.primary.color
    }
    return text
  }
}

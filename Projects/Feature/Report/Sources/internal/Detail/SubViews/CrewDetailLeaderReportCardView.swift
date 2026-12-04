//
//  CrewDetailLeaderReportCardView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 크루장 보고서 카드: 대상 라벨, 제목, 소개 한 줄, 가격.
/// 크루원에게는 크루원 할인가(정가에 줄을 긋고), 그 밖에는 정가를 보여준다 (C5, B1-8).
struct CrewDetailLeaderReportCardView: View {

  let report: CrewLeaderReport
  let onTap: () -> Void

  var body: some View {
    Button(action: onTap) {
      VStack(alignment: .leading, spacing: .zero) {
        if let targetName = report.targetName, !targetName.isEmpty {
          CrewStatusLabelView(title: targetName, tone: .neutral)
            .padding(.bottom, 12)
        }

        Text(report.title)
          .fonts(.bodyMediumBold)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)

        if let previewText = report.previewText, !previewText.isEmpty {
          Text(previewText)
            .fonts(.bodyMiniRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
            .lineLimit(1)
            .padding(.top, 6)
        }

        priceRow()
          .padding(.top, 16)
      }
      .frame(maxWidth: .infinity, alignment: .leading)
      .padding(16)
      .background(Asset.Colors.neutralWhite.color)
      .clipShape(RoundedRectangle(cornerRadius: 12))
      .overlay {
        RoundedRectangle(cornerRadius: 12)
          .stroke(Asset.Colors.neutralWeak.color, lineWidth: 1)
      }
      .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
  }

  // MARK: - private method

  private func priceRow() -> some View {
    HStack(alignment: .center, spacing: 10) {
      Text(report.isMemberPriceApplied ? L10n.crewDetailReportMemberPrice : L10n.crewDetailReportListPrice)
        .fonts(.bodyMiniRegular)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)

      Spacer(minLength: 0)

      if report.isMemberPriceApplied {
        Text(CrewFormat.won(report.price))
          .fonts(.bodyMiniRegular)
          .foregroundStyle(Asset.Colors.neutralSubtle.color)
          .strikethrough(true, color: Asset.Colors.neutralSubtle.color)
      }

      Text(CrewFormat.won(report.applicablePrice))
        .fonts(.titleMediumBold)
        .foregroundStyle(Asset.Colors.neutral.color)
    }
  }
}

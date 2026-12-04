//
//  MyCrewLeaderReportCardView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 크루장 보고서 카드 (C2-6): 대상, 구매 완료 또는 가격, 제목, 크루, 크루장과 등록일.
/// 산 보고서는 구매 후(C8), 아니면 사기 전(C7) 화면으로 간다 (같은 크루장 보고서 화면이 처지를 가린다).
struct MyCrewLeaderReportCardView: View {

  let report: CrewLeaderReport
  let action: () -> Void

  var body: some View {
    Button(action: action) {
      VStack(alignment: .leading, spacing: .zero) {
        HStack(spacing: 8) {
          if let targetName = report.targetName?.trimmedOrNil {
            CrewStatusLabelView(title: targetName, tone: .neutral)
          }

          Spacer(minLength: 0)

          priceText()
        }

        Text(report.title)
          .fonts(.bodyMediumBold)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)
          .padding(.top, 12)

        if let scheduleTitle = report.scheduleTitle?.trimmedOrNil {
          Text(scheduleTitle)
            .fonts(.bodyMiniRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
            .lineLimit(1)
            .padding(.top, 8)
        }

        HStack(spacing: 12) {
          if let leaderName = report.leaderName {
            Text(leaderName)
              .foregroundStyle(Asset.Colors.neutral.color)
          }
          if let createdAt = report.createdAt {
            Text(L10n.crewPropertyReportDate(CrewFormat.shortDate(createdAt)))
              .foregroundStyle(Asset.Colors.neutralSubtler.color)
          }
        }
        .fonts(.bodyMiniRegular)
        .lineLimit(1)
        .padding(.top, 4)
      }
      .padding(16)
      .frame(maxWidth: .infinity, alignment: .leading)
      .background(Asset.Colors.neutralWhite.color)
      .clipShape(RoundedRectangle(cornerRadius: 12))
      .overlay {
        RoundedRectangle(cornerRadius: 12)
          .stroke(Asset.Colors.gray150.color, lineWidth: 1)
      }
      .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
  }

  /// 산 보고서는 '구매 완료', 아니면 '크루원 할인가 9,900원' (크루원이 아니면 정가)
  @ViewBuilder
  private func priceText() -> some View {
    if report.isPurchased {
      Text(L10n.crewLeaderReportPurchased)
        .fonts(.bodyMiniRegular)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
    } else {
      HStack(spacing: 4) {
        Text(report.isMemberPriceApplied ? L10n.crewPurchasePriceMember : L10n.crewPurchasePriceList)
          .fonts(.bodyMiniRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
        Text(CrewFormat.won(report.applicablePrice))
          .fonts(.bodyMiniBold)
          .foregroundStyle(Asset.Colors.neutral.color)
      }
    }
  }
}

//
//  MyCrewLeaderReportCardView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 내 크루 '크루장 보고서' 카드 (C2-6): 대상, 산 보고서는 구매 완료 아니면 크루원 할인가, 제목, 크루, 크루장과 등록일.
/// 누르면 크루장 보고서 화면 (산 보고서는 C8, 아니면 C7)
struct MyCrewLeaderReportCardView: View {

  let report: CrewLeaderReport
  let onTap: () -> Void

  var body: some View {
    Button(action: onTap) {
      VStack(alignment: .leading, spacing: .zero) {
        HStack(spacing: 8) {
          if let targetName = report.targetName, !targetName.isEmpty {
            CrewStatusLabelView(title: targetName, tone: .neutral)
          }
          Spacer(minLength: 0)
          priceText()
        }
        .frame(minHeight: 20)
        .padding(.bottom, 12)

        Text(report.title)
          .fonts(.bodyLargeBold)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)

        if let scheduleTitle = report.scheduleTitle, !scheduleTitle.isEmpty {
          Text(scheduleTitle)
            .fonts(.bodyMiniRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
            .lineLimit(1)
            .padding(.top, 6)
        }

        // 정보 구분은 기호 없이 글자 굵기와 간격으로 한다.
        HStack(spacing: 8) {
          if let leaderName = report.leaderName, !leaderName.isEmpty {
            Text(leaderName)
              .fonts(.bodyMiniMedium)
              .foregroundStyle(Asset.Colors.neutral.color)
          }
          if let createdAt = report.createdAt {
            Text(L10n.crewPropertyReportDate(CrewFormat.shortDate(createdAt)))
              .fonts(.bodyMiniRegular)
              .foregroundStyle(Asset.Colors.neutralSubtler.color)
          }
        }
        .padding(.top, 4)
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

  /// 산 보고서는 '구매 완료', 아니면 보는 사람 가격 (크루원 할인가 또는 정가)
  @ViewBuilder
  private func priceText() -> some View {
    if report.isPurchased {
      Text(L10n.crewLeaderReportPurchased)
        .fonts(.bodyMiniRegular)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
    } else {
      HStack(spacing: 4) {
        Text(report.isMemberPriceApplied ? L10n.crewDetailReportMemberPrice : L10n.crewDetailReportListPrice)
          .fonts(.bodyMiniRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
        Text(CrewFormat.won(report.applicablePrice))
          .fonts(.bodyMiniBold)
          .foregroundStyle(Asset.Colors.neutral.color)
      }
    }
  }
}

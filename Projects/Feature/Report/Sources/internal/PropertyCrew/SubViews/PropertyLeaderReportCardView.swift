//
//  PropertyLeaderReportCardView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 매물 상세(A11)의 크루장 보고서 카드: 크루 제목 칩, 보고서 제목, 크루장과 등록일과 좋아요, 가격 종류와 보는 사람 가격
struct PropertyLeaderReportCardView: View {
  let report: CrewLeaderReport
  let onTap: () -> Void

  var body: some View {
    Button(action: onTap) {
      VStack(alignment: .leading, spacing: 0) {
        if let scheduleTitle = report.scheduleTitle, !scheduleTitle.isEmpty {
          Text(scheduleTitle)
            .fonts(.captionLargeMedium)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
            .lineLimit(1)
            .padding(.horizontal, 10)
            .padding(.vertical, 3)
            .background(Asset.Colors.neutralWeak.color)
            .clipShape(RoundedRectangle(cornerRadius: 4))
            .padding(.bottom, 12)
        }

        Text(report.title)
          .fonts(.bodyMediumBold)
          .foregroundStyle(Asset.Colors.neutral.color)
          .multilineTextAlignment(.leading)
          .lineLimit(2)

        // 정보 구분: 기호 없이 첫 항목(크루장)을 한 단계 진한 색으로, 사이 간격으로 나눈다.
        HStack(spacing: 8) {
          if let leaderName = report.leaderName, !leaderName.isEmpty {
            Text(leaderName)
              .foregroundStyle(Asset.Colors.neutral.color)
          }
          if let createdAt = report.createdAt {
            Text(L10n.crewPropertyReportDate(CrewFormat.shortDate(createdAt)))
              .foregroundStyle(Asset.Colors.neutralSubtler.color)
          }
          Text(L10n.crewPropertyReportLike(CrewFormat.decimal(report.likeCount)))
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
        }
        .fonts(.bodyMiniRegular)
        .lineLimit(1)
        .padding(.top, 6)

        HStack(alignment: .firstTextBaseline, spacing: 8) {
          Text(report.isMemberPriceApplied ? L10n.crewPurchasePriceMember : L10n.crewPurchasePriceList)
            .fonts(.bodyMiniRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
          Spacer(minLength: 0)
          Text(CrewFormat.won(report.applicablePrice))
            .fonts(.titleMediumBold)
            .foregroundStyle(Asset.Colors.neutral.color)
        }
        .padding(.top, 14)
      }
      .padding(16)
      .frame(maxWidth: .infinity, alignment: .leading)
      .background(.white)
      .clipShape(RoundedRectangle(cornerRadius: 12))
      .overlay {
        RoundedRectangle(cornerRadius: 12)
          .stroke(Asset.Colors.gray150.color, lineWidth: 1)
      }
      .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
  }
}

//
//  ReportPurchaseCardView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 보고서 구매 내역 카드: 대상, 보고서 제목, 크루장과 구매일, 산 가격 종류와 금액
struct ReportPurchaseCardView: View {
  let order: CrewOrder
  let onTap: () -> Void

  private var priceTypeTitle: String? {
    switch order.report?.priceType {
    case .member: L10n.crewPurchasePriceMember
    case .list: L10n.crewPurchasePriceList
    case nil: nil
    }
  }

  var body: some View {
    Button(action: onTap) {
      VStack(alignment: .leading, spacing: 0) {
        HStack(alignment: .top, spacing: 8) {
          if let targetName = order.report?.targetName, !targetName.isEmpty {
            Text(targetName)
              .fonts(.captionLargeMedium)
              .foregroundStyle(Asset.Colors.neutralSubtler.color)
              .lineLimit(1)
              .padding(.horizontal, 10)
              .padding(.vertical, 3)
              .background(Asset.Colors.neutralWeak.color)
              .clipShape(RoundedRectangle(cornerRadius: 4))
          }
          Spacer(minLength: 0)
          Asset.Images.arrowRightNoShaftGray.image
            .resizable()
            .renderingMode(.template)
            .foregroundStyle(Asset.Colors.neutralSubtle.color)
            .frame(width: 16, height: 16)
        }

        Text(order.report?.title ?? "")
          .fonts(.bodyMediumBold)
          .foregroundStyle(Asset.Colors.neutral.color)
          .multilineTextAlignment(.leading)
          .lineLimit(2)
          .padding(.top, 12)

        // 정보 구분: 기호 없이 첫 항목(크루장)을 한 단계 진하게, 사이 간격으로 나눈다.
        HStack(spacing: 8) {
          if let leaderName = order.report?.leaderName, !leaderName.isEmpty {
            Text(leaderName)
              .fonts(.bodyMiniRegular)
              .foregroundStyle(Asset.Colors.neutral.color)
          }
          if let purchasedAt = order.paidAt ?? order.createdAt {
            Text(L10n.crewPurchaseDate(CrewFormat.shortDate(purchasedAt)))
              .fonts(.bodyMiniRegular)
              .foregroundStyle(Asset.Colors.neutralSubtler.color)
          }
        }
        .padding(.top, 6)

        HStack(spacing: 8) {
          if let priceTypeTitle {
            Text(priceTypeTitle)
              .fonts(.bodyMiniRegular)
              .foregroundStyle(Asset.Colors.neutralSubtler.color)
          }
          Spacer(minLength: 0)
          Text(CrewFormat.won(order.amount))
            .fonts(.bodySmallBold)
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

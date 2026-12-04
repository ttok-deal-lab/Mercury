//
//  CrewDetailPropertySummaryItemView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import UIComponent

/// 첫 화면의 대상 물건 요약 한 칸: 방문 순서, 사진, 이름, 감정가, 매각기일과 유찰
struct CrewDetailPropertySummaryItemView: View {

  let property: CrewProperty

  var body: some View {
    HStack(spacing: 10) {
      CachedAsyncImage(url: property.pictureURL) { image in
        image
          .resizable()
          .scaledToFill()
      } placeholder: {
        Asset.Colors.neutralWeak.color
      }
      .frame(width: 56, height: 56)
      .clipShape(RoundedRectangle(cornerRadius: 6))
      .overlay(alignment: .topLeading) {
        Text("\(property.visitOrder)")
          .fonts(.captionLargeMedium)
          .foregroundStyle(Asset.Colors.neutralWhite.color)
          .frame(minWidth: 18, minHeight: 20)
          .background(Asset.Colors.neutral.color)
          .clipShape(RoundedRectangle(cornerRadius: 4))
          .padding(4)
      }

      VStack(alignment: .leading, spacing: 1) {
        Text(CrewFormat.propertyName(property))
          .fonts(.bodyMicroMedium)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)

        Text(property.appraisalPrice.toKoreanManWon)
          .fonts(.bodySmallBold)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)

        HStack(spacing: 8) {
          if let salesDate = property.salesDate {
            Text(L10n.crewDetailSaleDate(CrewFormat.shortDate(salesDate)))
          }
          Text(CrewFormat.failBid(property.failBidCount))
        }
        .fonts(.captionLargeMedium)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
        .lineLimit(1)
      }

      Spacer(minLength: 0)
    }
    .padding(8)
    .frame(width: 215, height: 72)
    .overlay {
      RoundedRectangle(cornerRadius: 8)
        .stroke(Asset.Colors.neutralWeak.color, lineWidth: 1)
    }
    .contentShape(Rectangle())
  }
}

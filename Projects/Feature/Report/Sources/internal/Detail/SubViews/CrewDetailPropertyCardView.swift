//
//  CrewDetailPropertyCardView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import UIComponent

/// 대상 물건 카드: 사진과 매각기일까지 남은 날, 감정가, 이름, 주소, 물건 종류와 유찰, 찜 수
struct CrewDetailPropertyCardView: View {

  let property: CrewProperty

  var body: some View {
    HStack(spacing: 16) {
      CachedAsyncImage(url: property.pictureURL) { image in
        image
          .resizable()
          .scaledToFill()
      } placeholder: {
        Asset.Colors.neutralWeak.color
          .overlay {
            Asset.Images.gallery.image
              .renderingMode(.template)
              .resizable()
              .scaledToFit()
              .frame(width: 24, height: 24)
              .foregroundStyle(Asset.Colors.neutralMuted.color)
          }
      }
      .frame(width: 100, height: 100)
      .clipShape(RoundedRectangle(cornerRadius: 8))
      .overlay(alignment: .topLeading) {
        if let saleLabel {
          Text(saleLabel)
            .fonts(.captionLargeMedium)
            .foregroundStyle(Asset.Colors.neutralWhite.color)
            .padding(.horizontal, 6)
            .padding(.vertical, 3)
            .background(property.isSoldOut ? Asset.Colors.neutralSubtler.color : Asset.Colors.neutral.color)
            .clipShape(RoundedRectangle(cornerRadius: 4))
            .padding(6)
        }
      }

      VStack(alignment: .leading, spacing: 2) {
        Text(property.appraisalPrice.toKoreanManWon)
          .fonts(.bodyLargeBold)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)

        Text(CrewFormat.propertyName(property))
          .fonts(.bodyMicroMedium)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)

        if property.buildingName?.isEmpty == false {
          Text(property.address)
            .fonts(.bodyMicroRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
            .lineLimit(1)
        }

        Spacer(minLength: 0)

        HStack(spacing: 5) {
          if let categoryName = AuctionSalesCategory.mostSpecific(in: property.categories)?.displayName {
            CrewStatusLabelView(title: categoryName, tone: .primary)
          }

          CrewStatusLabelView(title: CrewFormat.failBid(property.failBidCount), tone: .neutral)

          Spacer(minLength: 0)

          Asset.Images.heart.image
            .renderingMode(.template)
            .resizable()
            .frame(width: 16, height: 16)
            .foregroundStyle(Asset.Colors.neutralMuted.color)

          Text("\(property.zzimCount)")
            .fonts(.bodyMicroMedium)
            .foregroundStyle(Asset.Colors.neutralSubtle.color)
        }
      }
      .padding(.vertical, 4)
    }
    .frame(height: 100)
    .contentShape(Rectangle())
  }

  // MARK: - private method

  /// 매각된 물건은 '매각', 그 밖에는 매각기일까지 D-n
  private var saleLabel: String? {
    if property.isSoldOut {
      return L10n.auctionDetailSaleStatus
    }
    return property.salesDate.map { CrewFormat.saleDDay($0) }
  }
}

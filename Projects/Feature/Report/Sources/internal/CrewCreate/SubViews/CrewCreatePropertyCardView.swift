//
//  CrewCreatePropertyCardView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import UIComponent

/// 크루 만들기 물건 카드: 사진(매각기일 D-n 또는 매각), 감정가, 이름, 주소, 종류와 유찰.
/// 오른쪽 위·아래는 화면마다 다르다 (1/3 은 빼기와 순서 손잡이, 고르기 화면은 순서 동그라미).
struct CrewCreatePropertyCardView<TopAccessory: View, BottomAccessory: View>: View {

  let item: CrewCreatePropertyItem
  @ViewBuilder let topAccessory: () -> TopAccessory
  @ViewBuilder let bottomAccessory: () -> BottomAccessory

  var body: some View {
    HStack(alignment: .top, spacing: 16) {
      CachedAsyncImage(url: item.pictureURL) { image in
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
            .background(item.isSoldOut ? Asset.Colors.neutralSubtler.color : Asset.Colors.neutral.color)
            .clipShape(RoundedRectangle(cornerRadius: 4))
            .padding(6)
        }
      }

      VStack(alignment: .leading, spacing: 2) {
        Text(item.price.toKoreanManWon)
          .fonts(.bodyLargeBold)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)

        Text(item.name)
          .fonts(.bodyMicroRegular)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)

        Text(item.shortAddress)
          .fonts(.bodyMicroRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
          .lineLimit(1)

        Spacer(minLength: 0)

        HStack(spacing: 5) {
          if let categoryName = AuctionSalesCategory.mostSpecific(in: item.categories)?.displayName {
            CrewStatusLabelView(title: categoryName, tone: .primary)
          }
          CrewStatusLabelView(title: CrewFormat.failBid(item.failBidCount), tone: .neutral)
        }
      }
      .padding(.vertical, 4)
      .frame(maxWidth: .infinity, alignment: .leading)

      VStack(spacing: 0) {
        topAccessory()
        Spacer(minLength: 0)
        bottomAccessory()
      }
      .padding(.vertical, 4)
    }
    .frame(height: 100)
    .contentShape(Rectangle())
  }

  // MARK: - private method

  /// 매각된 물건은 '매각', 그 밖에는 매각기일까지 D-n
  private var saleLabel: String? {
    if item.isSoldOut {
      return L10n.auctionDetailSaleStatus
    }
    return item.salesDate.map { CrewFormat.saleDDay($0) }
  }
}

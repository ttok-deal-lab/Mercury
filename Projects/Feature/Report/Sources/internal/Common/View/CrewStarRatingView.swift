//
//  CrewStarRatingView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 별 5개. 0.5 단위로 반만 채운 별도 그린다 (리뷰 목록 B2-2, 리뷰 작성 C9).
struct CrewStarRatingView: View {
  static let maxRating = 5

  let rating: Double
  let starSize: CGFloat
  var spacing: CGFloat = 4

  var body: some View {
    HStack(spacing: spacing) {
      ForEach(0..<Self.maxRating, id: \.self) { index in
        star(fill: min(max(rating - Double(index), 0), 1))
      }
    }
  }

  // MARK: - private method

  /// 빈 별 위에 채운 별을 채운 비율만큼 왼쪽부터 덮는다.
  private func star(fill: Double) -> some View {
    starImage(color: Asset.Colors.neutralWeak.color)
      .overlay(alignment: .leading) {
        starImage(color: Asset.Colors.warning.color)
          .mask(alignment: .leading) {
            Rectangle()
              .frame(width: starSize * fill)
          }
      }
  }

  private func starImage(color: Color) -> some View {
    Asset.Images.star.image
      .renderingMode(.template)
      .resizable()
      .scaledToFit()
      .foregroundStyle(color)
      .frame(width: starSize, height: starSize)
  }
}

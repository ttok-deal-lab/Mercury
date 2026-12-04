//
//  CrewReviewStarPickerView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 별점 고르기 (C9). 별의 왼쪽 반을 누르면 0.5, 오른쪽 반이면 1점이 채워지고, 문질러도 0.5 단위로 따라간다.
struct CrewReviewStarPickerView: View {
  static let starSize: CGFloat = 30
  static let spacing: CGFloat = 10

  let rating: Double
  let isEnabled: Bool
  let onChange: (Double) -> Void

  private static var totalWidth: CGFloat {
    starSize * CGFloat(CrewStarRatingView.maxRating) + spacing * CGFloat(CrewStarRatingView.maxRating - 1)
  }

  var body: some View {
    CrewStarRatingView(rating: rating, starSize: Self.starSize, spacing: Self.spacing)
      .padding(.vertical, 3)
      .contentShape(Rectangle())
      .gesture(
        DragGesture(minimumDistance: 0)
          .onChanged { value in
            guard isEnabled else { return }
            onChange(Self.rating(at: value.location.x))
          }
      )
      .accessibilityElement()
      .accessibilityValue(String(format: "%.1f", rating))
      .accessibilityAdjustableAction { direction in
        guard isEnabled else { return }
        switch direction {
        case .increment: onChange(rating + CrewReviewFormModelData.ratingStep)
        case .decrement: onChange(rating - CrewReviewFormModelData.ratingStep)
        @unknown default: break
        }
      }
  }

  /// 누른 위치를 별 칸 기준 점수로 바꾼다. 별 사이 간격은 왼쪽 별에 붙인다.
  private static func rating(at x: CGFloat) -> Double {
    let cellWidth = starSize + spacing
    let clamped = min(max(x, 0), totalWidth)
    let index = min(Int(clamped / cellWidth), CrewStarRatingView.maxRating - 1)
    let offsetInStar = clamped - CGFloat(index) * cellWidth
    let fill: Double = offsetInStar < starSize / 2 ? 0.5 : 1
    return Double(index) + fill
  }
}

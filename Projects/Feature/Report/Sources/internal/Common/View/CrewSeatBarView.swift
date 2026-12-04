//
//  CrewSeatBarView.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

import SwiftUI

import UIComponent

/// 모집 막대 (48). 남은 자리가 적으면 critical 로 채운다.
struct CrewSeatBarView: View {

  /// 확정 인원 / 정원 (0~1). nil 이면 빈 막대 (모집예정)
  let filledRatio: Double?
  var isCritical: Bool = false
  /// 모집이 끝난 크루는 회색으로 꽉 채운다.
  var isClosed: Bool = false
  var width: CGFloat = 48
  /// 크루장 센터·운영 중 카드는 6 (피그마 D3-1, D4)
  var height: CGFloat = 4

  private var fillColor: Color {
    if isClosed { return Asset.Colors.neutralSubtle.color }
    return isCritical ? Asset.Colors.critical.color : Asset.Colors.primary.color
  }

  var body: some View {
    Capsule()
      .fill(Asset.Colors.neutralWeak.color)
      .frame(width: width, height: height)
      .overlay(alignment: .leading) {
        if let filledRatio {
          Capsule()
            .fill(fillColor)
            .frame(width: width * (isClosed ? 1 : min(max(filledRatio, 0), 1)))
        }
      }
  }
}

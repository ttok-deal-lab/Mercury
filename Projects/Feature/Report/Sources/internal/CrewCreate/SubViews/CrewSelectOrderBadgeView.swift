//
//  CrewSelectOrderBadgeView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 물건 고르기 동그라미: 고른 순서 번호, 빈 동그라미, 고를 수 없음(매각)
struct CrewSelectOrderBadgeView: View {

  /// 고른 순서 (1부터). nil 이면 고르지 않음
  let order: Int?
  var isDisabled: Bool = false

  var body: some View {
    ZStack {
      if let order {
        Circle()
          .fill(Asset.Colors.primary.color)
        Text(verbatim: "\(order)")
          .fonts(.bodyMicroBold)
          .foregroundStyle(Asset.Colors.neutralWhite.color)
      } else {
        Circle()
          .fill(isDisabled ? Asset.Colors.neutralWeak.color : Asset.Colors.neutralWhite.color)
        Circle()
          .stroke(Asset.Colors.neutralMuted.color, lineWidth: 1)
      }
    }
    .frame(width: 24, height: 24)
  }
}

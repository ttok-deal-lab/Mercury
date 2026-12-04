//
//  CrewPropertyPickRowView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

/// 찜한 물건, 물건 검색의 한 줄: 물건 카드 + 오른쪽 위 순서 동그라미
struct CrewPropertyPickRowView: View {

  let item: CrewCreatePropertyItem
  let order: Int?
  let onTap: () -> Void

  var body: some View {
    Button(action: onTap) {
      CrewCreatePropertyCardView(item: item) {
        CrewSelectOrderBadgeView(order: order, isDisabled: item.isSoldOut)
      } bottomAccessory: {
        EmptyView()
      }
    }
    .buttonStyle(.plain)
  }
}

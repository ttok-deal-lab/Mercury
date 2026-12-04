//
//  CrewCommentMenuView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// ⋯ 를 누르면 뜨는 메뉴 팝업 (B1-3)
struct CrewCommentMenuView: View {
  static let width: CGFloat = 160
  static let itemHeight: CGFloat = 48
  static let verticalPadding: CGFloat = 6

  let items: [CrewCommentMenuItemType]
  let onSelect: (CrewCommentMenuItemType) -> Void

  static func height(itemCount: Int) -> CGFloat {
    CGFloat(itemCount) * itemHeight + verticalPadding * 2
  }

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      ForEach(items, id: \.self) { item in
        Button {
          onSelect(item)
        } label: {
          Text(item.title)
            .fonts(.bodyMediumMedium)
            .foregroundStyle(Asset.Colors.neutral.color)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 20)
            .frame(height: Self.itemHeight)
            .contentShape(Rectangle())
        }
      }
    }
    .padding(.vertical, Self.verticalPadding)
    .frame(width: Self.width)
    .background(Asset.Colors.neutralWhite.color)
    .clipShape(RoundedRectangle(cornerRadius: 12))
    .overlay {
      RoundedRectangle(cornerRadius: 12)
        .stroke(Asset.Colors.neutralWeak.color, lineWidth: 1)
    }
    .shadows(.shadowHigh)
  }
}

//
//  CrewPopupMenuView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// ⋮ 버튼에서 여는 메뉴 (피그마 D5). 시스템 Menu 는 모양을 바꿀 수 없어 직접 그린다.
struct CrewPopupMenuView: View {
  static let width: CGFloat = 160
  /// 버튼 아래(또는 위)와 메뉴 사이 간격
  static let gap: CGFloat = 6
  private static let rowHeight: CGFloat = 48
  private static let verticalPadding: CGFloat = 8

  let items: [(title: String, action: () -> Void)]

  static func height(itemCount: Int) -> CGFloat {
    verticalPadding * 2 + rowHeight * CGFloat(itemCount)
  }

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      ForEach(items.indices, id: \.self) { index in
        Button {
          items[index].action()
        } label: {
          Text(items[index].title)
            .fonts(.bodyMediumRegular)
            .foregroundStyle(Asset.Colors.neutral.color)
            .padding(.horizontal, 20)
            .frame(maxWidth: .infinity, minHeight: Self.rowHeight, alignment: .leading)
            .contentShape(Rectangle())
        }
      }
    }
    .padding(.vertical, Self.verticalPadding)
    .frame(width: Self.width)
    .background(Asset.Colors.neutralWhite.color)
    .clipShape(RoundedRectangle(cornerRadius: 8))
    .overlay {
      RoundedRectangle(cornerRadius: 8)
        .stroke(Asset.Colors.gray150.color, lineWidth: 1)
    }
    // 피그마는 흐림 없이 오른쪽 아래로 민 그림자다.
    .shadow(color: Asset.Colors.shadow.color.opacity(0.1), radius: 0, x: 2, y: 4)
  }
}

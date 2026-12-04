//
//  MyPageMenuRowView.swift
//  MyPage
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 설정 탭 메뉴 한 줄 (높이 56). 오른쪽 글자는 건수나 보유 포인트처럼 지금 상태를 알려주는 값이라 primary 로 쓴다.
struct MyPageMenuRowView: View {
  let item: MyPageItemType
  /// 예) 참여 중 3, 1,000P, 운영 중 3. 없으면 화살표만 보인다.
  let trailingText: String?
  let onTap: () -> Void

  var body: some View {
    Button(action: onTap) {
      HStack(spacing: 0) {
        item.icon
          .frame(width: 20, height: 20)
          .padding(.trailing, 12)

        Text(item.title)
          .fonts(.bodyLargeRegular)
          .foregroundStyle(Asset.Colors.neutral.color)

        Spacer(minLength: 8)

        if let trailingText {
          Text(trailingText)
            .fonts(.bodySmallRegular)
            .foregroundStyle(Asset.Colors.primary.color)
            .padding(.trailing, 8)
        }

        Asset.Images.arrowRightNoShaftGray.image
          .resizable()
          .renderingMode(.template)
          .foregroundStyle(Asset.Colors.neutralSubtle.color)
          .frame(width: 16, height: 16)
      }
      .padding(.horizontal, 20)
      .frame(height: 56)
      .contentShape(Rectangle())
    }
    .buttonStyle(PressableBackgroundStyle(pressedColor: Asset.Colors.gray50BackgroundMuted.color))
  }
}

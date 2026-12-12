//
//  CrewButtonView.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

import SwiftUI

import UIComponent

/// 임장크루 화면의 버튼. 비활성일 때는 제목에 불가 사유를 넣어 쓴다 (예: 정원이 다 찼어요).
struct CrewButtonView: View {

  let title: String
  var style: CrewButtonStyleType = .primary
  var size: CrewButtonSizeType = .large
  var isEnabled: Bool = true
  /// false 면 글자 폭에 맞춘다 (카드 오른쪽의 작은 버튼)
  var isFullWidth: Bool = true
  let action: () -> Void

  var body: some View {
    Button(action: action) {
      Text(title)
        .fonts(size.font)
        .foregroundStyle(isEnabled ? style.textColor : Asset.Colors.neutralSubtle.color)
        .lineLimit(1)
        .padding(.horizontal, isFullWidth ? 8 : 12)
        .frame(maxWidth: isFullWidth ? .infinity : nil, minHeight: size.height)
        .background(isEnabled ? style.backgroundColor : Asset.Colors.neutralWeak.color)
        .clipShape(RoundedRectangle(cornerRadius: size.cornerRadius))
        .overlay {
          if isEnabled, let borderColor = style.borderColor {
            RoundedRectangle(cornerRadius: size.cornerRadius)
              .stroke(borderColor, lineWidth: 1)
          }
        }
    }
    .disabled(!isEnabled)
  }
}

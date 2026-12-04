//
//  CrewReviewVisibilityOptionView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 공개 범위 선택 버튼. 고르면 파란 테두리와 글자
struct CrewReviewVisibilityOptionView: View {

  let title: String
  let isSelected: Bool
  let action: () -> Void

  var body: some View {
    Button(action: action) {
      Text(title)
        .fonts(.bodyMiniMedium)
        .foregroundStyle(isSelected ? Asset.Colors.primary.color : Asset.Colors.neutralSubtler.color)
        .frame(maxWidth: .infinity)
        .frame(height: 49)
        .background(Asset.Colors.neutralWhite.color)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .overlay {
          RoundedRectangle(cornerRadius: 10)
            .stroke(isSelected ? Asset.Colors.primary.color : Asset.Colors.gray150.color, lineWidth: 1)
        }
    }
  }
}

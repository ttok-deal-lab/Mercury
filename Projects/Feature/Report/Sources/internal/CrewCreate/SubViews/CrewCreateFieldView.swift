//
//  CrewCreateFieldView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 눌러서 고르는 입력 칸 (지역, 날짜, 시간). 자동 입력이면 파란 바탕에 '자동' 라벨
struct CrewCreateFieldView: View {

  let text: String?
  let placeholder: String
  var isAuto: Bool = false
  var icon: Image?
  var isError: Bool = false
  let onTap: () -> Void

  var body: some View {
    Button(action: onTap) {
      HStack(spacing: 8) {
        Text(text ?? placeholder)
          .fonts(.bodyMediumRegular)
          .foregroundStyle(text == nil ? Asset.Colors.neutralSubtle.color : Asset.Colors.neutral.color)
          .lineLimit(1)

        Spacer(minLength: 0)

        if isAuto {
          CrewStatusLabelView(title: L10n.crewCreateAuto, tone: .primary)
        }

        if let icon {
          icon
            .renderingMode(.template)
            .resizable()
            .scaledToFit()
            .frame(width: 18, height: 18)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
        }
      }
      .padding(.horizontal, 16)
      .frame(height: 48)
      .background(isAuto ? Asset.Colors.primaryLight.color : Asset.Colors.neutralLight.color)
      .clipShape(RoundedRectangle(cornerRadius: 8))
      .overlay {
        if isError {
          RoundedRectangle(cornerRadius: 8)
            .stroke(Asset.Colors.critical.color, lineWidth: 1)
        }
      }
      .contentShape(Rectangle())
    }
  }
}

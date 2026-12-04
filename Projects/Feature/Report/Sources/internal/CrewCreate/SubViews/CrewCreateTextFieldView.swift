//
//  CrewCreateTextFieldView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 글자를 쓰는 입력 칸 (제목, 정원, 참가비, 모임 장소). 오른쪽에 '자동' 라벨, 단위, 아이콘 버튼을 붙일 수 있다.
struct CrewCreateTextFieldView: View {

  @Binding var text: String
  let placeholder: String
  var isAuto: Bool = false
  var unit: String?
  var isNumeric: Bool = false
  var icon: Image?
  var onTapIcon: (() -> Void)?
  /// UI 자동화용
  var identifier: String?

  var body: some View {
    HStack(spacing: 8) {
      ZStack(alignment: .leading) {
        if text.isEmpty {
          Text(placeholder)
            .fonts(.bodyMediumRegular)
            .foregroundStyle(Asset.Colors.neutralSubtle.color)
            .lineLimit(1)
        }

        TextField("", text: $text)
          .fonts(.bodyMediumRegular)
          .foregroundStyle(Asset.Colors.neutral.color)
          .keyboardType(isNumeric ? .numberPad : .default)
          .autocorrectionDisabled()
          .accessibilityIdentifier(identifier ?? "")
      }

      if isAuto {
        CrewStatusLabelView(title: L10n.crewCreateAuto, tone: .primary)
      }

      if let unit {
        Text(unit)
          .fonts(.bodyMediumRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
      }

      if let icon {
        Button {
          onTapIcon?()
        } label: {
          icon
            .renderingMode(.template)
            .resizable()
            .scaledToFit()
            .frame(width: 18, height: 18)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
            .frame(width: 32, height: 32)
            .contentShape(Rectangle())
        }
      }
    }
    .padding(.leading, 16)
    .padding(.trailing, icon == nil ? 16 : 8)
    .frame(height: 48)
    .background(isAuto ? Asset.Colors.primaryLight.color : Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 8))
  }
}

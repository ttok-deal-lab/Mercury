//
//  CrewComposerBarView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 화면 아래 입력 줄. 크루장 답글(댓글 E6-7, 리뷰 B2-2)과 내 댓글 수정에 쓴다.
struct CrewComposerBarView: View {

  let title: String
  @Binding var text: String
  let placeholder: String
  let buttonTitle: String
  let canSubmit: Bool
  var focus: FocusState<Bool>.Binding
  let onClose: () -> Void
  let onSubmit: () -> Void

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      Rectangle()
        .fill(Asset.Colors.neutralWeak.color)
        .frame(height: 1)

      HStack(spacing: 8) {
        Text(title)
          .fonts(.bodyMiniMedium)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
          .lineLimit(1)

        Spacer(minLength: 0)

        Button(action: onClose) {
          Asset.Images.close.image
            .renderingMode(.template)
            .resizable()
            .scaledToFit()
            .frame(width: 12, height: 12)
            .foregroundStyle(Asset.Colors.neutralSubtle.color)
            .frame(width: 28, height: 28)
            .contentShape(Rectangle())
        }
        .padding(.trailing, -6)
      }
      .frame(height: 28)
      .padding(.top, 5)
      .padding(.horizontal, 20)

      CrewComposerFieldView(
        text: $text,
        placeholder: placeholder,
        buttonTitle: buttonTitle,
        isEnabled: true,
        canSubmit: canSubmit,
        focus: focus,
        onSubmit: onSubmit
      )
      .padding(.top, 4)
      .padding(.horizontal, 20)
      .padding(.bottom, 12)
    }
    .background(Asset.Colors.neutralWhite.color)
  }
}

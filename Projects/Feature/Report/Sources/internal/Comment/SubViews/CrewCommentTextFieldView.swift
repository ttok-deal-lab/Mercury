//
//  CrewCommentTextFieldView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 댓글 입력 칸과 등록 버튼. 위 새 댓글 칸과 아래 답글, 수정 줄이 같이 쓴다.
struct CrewCommentTextFieldView: View {

  @Binding var text: String
  let placeholder: String
  let buttonTitle: String
  let isEnabled: Bool
  let canSubmit: Bool
  /// false 면 입력 중일 때만 버튼을 보여준다 (위 새 댓글 칸).
  var alwaysShowsButton = true
  var focus: FocusState<Bool>.Binding
  let onSubmit: () -> Void

  var body: some View {
    HStack(alignment: .bottom, spacing: 8) {
      TextField(
        "",
        text: $text,
        prompt: Text(placeholder).foregroundStyle(Asset.Colors.neutralSubtle.color),
        axis: .vertical
      )
      .fonts(.bodyMediumMedium)
      .foregroundStyle(Asset.Colors.neutral.color)
      .lineLimit(1...4)
      .focused(focus)
      .disabled(!isEnabled)
      .padding(.horizontal, 16)
      .padding(.vertical, 12)
      .frame(minHeight: 46)
      .background(Asset.Colors.neutralLight.color)
      .clipShape(RoundedRectangle(cornerRadius: 10))

      if alwaysShowsButton || focus.wrappedValue || !text.isEmpty {
        CrewButtonView(title: buttonTitle, size: .regular, isEnabled: canSubmit, action: onSubmit)
          .frame(width: 64)
          .padding(.bottom, 1)
      }
    }
  }
}

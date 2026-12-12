//
//  CrewLeaderIntroEditorView.swift
//  Report
//
//  Created by 최수훈 on 10/9/26.
//

import SwiftUI

import UIComponent

/// 여러 줄 입력. maxLength 를 주면 오른쪽 아래에 글자 수를 보여주고 그 이상은 잘라낸다.
struct CrewLeaderIntroEditorView: View {
  
  @Binding var text: String
  let placeholder: String
  var maxLength: Int?
  var height: CGFloat = 200
  
  var body: some View {
    ZStack(alignment: .topLeading) {
      if text.isEmpty {
        Text(placeholder)
          .fonts(.bodyMediumRegular)
          .foregroundStyle(Asset.Colors.neutralSubtle.color)
          .padding(.horizontal, 16)
          .padding(.vertical, 14)
      }
      
      TextEditor(text: $text)
        .fonts(.bodyMediumRegular)
        .foregroundStyle(Asset.Colors.neutral.color)
        .scrollContentBackground(.hidden)
        .padding(.horizontal, 11)
        .padding(.top, 6)
        .padding(.bottom, maxLength == nil ? 6 : 30)
    }
    .overlay(alignment: .bottomTrailing) {
      if let maxLength {
        // 숫자에 쉼표를 넣지 않는다 (피그마 86/1000).
        Text(verbatim: "\(text.count)/\(maxLength)")
          .fonts(.bodyMicroRegular)
          .foregroundStyle(Asset.Colors.neutralSubtle.color)
          .monospacedDigit()
          .padding(.trailing, 16)
          .padding(.bottom, 12)
      }
    }
    .frame(height: height)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 12))
    .onChange(of: text) { _, newValue in
      if let maxLength, newValue.count > maxLength {
        text = String(newValue.prefix(maxLength))
      }
    }
  }
}

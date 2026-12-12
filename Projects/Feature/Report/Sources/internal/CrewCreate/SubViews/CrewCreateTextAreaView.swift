//
//  CrewCreateTextAreaView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 여러 줄 입력 (그 밖의 임장 대상, 크루 소개, 준비사항). 자동 입력이면 파란 바탕과 '자동' 라벨, maxLength 를 주면 글자 수
struct CrewCreateTextAreaView: View {

  @Binding var text: String
  let placeholder: String
  var maxLength: Int?
  var isAuto: Bool = false
  var height: CGFloat = 96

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
        .padding(.leading, 11)
        .padding(.trailing, isAuto ? 52 : 11)
        .padding(.top, 6)
        .padding(.bottom, maxLength == nil ? 6 : 30)
    }
    .overlay(alignment: .topTrailing) {
      if isAuto {
        CrewStatusLabelView(title: L10n.crewCreateAuto, tone: .primary)
          .padding(.top, 14)
          .padding(.trailing, 16)
      }
    }
    .overlay(alignment: .bottomTrailing) {
      if let maxLength {
        // 숫자에 쉼표를 넣지 않는다 (피그마 184/2000).
        Text(verbatim: "\(text.count)/\(maxLength)")
          .fonts(.bodyMicroRegular)
          .foregroundStyle(Asset.Colors.neutralSubtle.color)
          .monospacedDigit()
          .padding(.trailing, 16)
          .padding(.bottom, 12)
      }
    }
    .frame(height: height)
    .background(isAuto ? Asset.Colors.primaryLight.color : Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 8))
  }
}

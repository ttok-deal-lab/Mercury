//
//  CrewCreateSectionView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 크루 만들기 항목: 라벨(선택 항목은 '(선택)'), 오른쪽 글자 버튼, 내용, 아래 도움말
struct CrewCreateSectionView<Content: View>: View {

  private let title: String
  private let isOptional: Bool
  private let actionTitle: String?
  private let action: (() -> Void)?
  private let helpTexts: [String]
  private let helpTone: CrewCreateHelpToneType
  private let content: Content

  init(
    title: String,
    isOptional: Bool = false,
    actionTitle: String? = nil,
    action: (() -> Void)? = nil,
    helpTexts: [String] = [],
    helpTone: CrewCreateHelpToneType = .normal,
    @ViewBuilder content: () -> Content
  ) {
    self.title = title
    self.isOptional = isOptional
    self.actionTitle = actionTitle
    self.action = action
    self.helpTexts = helpTexts
    self.helpTone = helpTone
    self.content = content()
  }

  var body: some View {
    VStack(alignment: .leading, spacing: 10) {
      HStack(alignment: .firstTextBaseline, spacing: 4) {
        Text(title)
          .fonts(.bodyMiniBold)
          .foregroundStyle(Asset.Colors.neutral.color)

        if isOptional {
          Text(L10n.crewLeaderApplyOptional)
            .fonts(.bodyMiniRegular)
            .foregroundStyle(Asset.Colors.neutralSubtle.color)
        }

        Spacer(minLength: 0)

        if let actionTitle, let action {
          Button(action: action) {
            Text(actionTitle)
              .fonts(.bodyMiniRegular)
              .foregroundStyle(Asset.Colors.primary.color)
          }
        }
      }

      content

      if !helpTexts.isEmpty {
        VStack(alignment: .leading, spacing: 0) {
          ForEach(helpTexts, id: \.self) { text in
            Text(text)
              .fonts(.bodyMicroRegular)
              .foregroundStyle(helpTone.color)
              .fixedSize(horizontal: false, vertical: true)
          }
        }
        .padding(.top, -2)
      }
    }
    .frame(maxWidth: .infinity, alignment: .leading)
  }
}

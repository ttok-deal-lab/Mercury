//
//  CrewLeaderFormSectionView.swift
//  Report
//
//  Created by 최수훈 on 10/9/26.
//

import SwiftUI

import UIComponent

/// 신청 폼 항목: 라벨(선택 항목은 '(선택)'), 오른쪽 보조 글, 내용, 아래 도움말
struct CrewLeaderFormSectionView<Content: View>: View {
  
  private let title: String
  private let isRequired: Bool
  private let isOptional: Bool
  private let trailingText: String?
  private let description: String?
  private let helpTexts: [String]
  private let content: Content
  
  init(
    title: String,
    isRequired: Bool = false,
    isOptional: Bool = false,
    trailingText: String? = nil,
    description: String? = nil,
    helpTexts: [String] = [],
    @ViewBuilder content: () -> Content
  ) {
    self.title = title
    self.isRequired = isRequired
    self.isOptional = isOptional
    self.trailingText = trailingText
    self.description = description
    self.helpTexts = helpTexts
    self.content = content()
  }
  
  var body: some View {
    VStack(alignment: .leading, spacing: 8) {
      HStack(alignment: .firstTextBaseline, spacing: 4) {
        Text(title)
          .fonts(.bodyMiniBold)
          .foregroundStyle(Asset.Colors.neutral.color)
        
        if isOptional {
          Text(L10n.crewLeaderApplyOptional)
            .fonts(.bodyMiniMedium)
            .foregroundStyle(Asset.Colors.neutralMuted.color)
        }
        
        if isRequired {
          Text("*")
            .fonts(.bodyMicroBold)
            .foregroundStyle(Asset.Colors.critical.color)
        }
        
        Spacer(minLength: 0)
        
        if let trailingText {
          Text(trailingText)
            .fonts(.bodyMicroRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
        }
      }
      .padding(.bottom, 4)
      
      if let description {
        Text(description)
          .fonts(.bodyMicroRegular)
          .foregroundStyle(Asset.Colors.neutralSubtle.color)
      }
      
      content
      
      if !helpTexts.isEmpty {
        VStack(alignment: .leading, spacing: 2) {
          ForEach(helpTexts, id: \.self) { text in
            Text(text)
              .fonts(.bodyMicroRegular)
              .foregroundStyle(Asset.Colors.neutralSubtler.color)
              .fixedSize(horizontal: false, vertical: true)
          }
        }
      }
    }
    .frame(maxWidth: .infinity, alignment: .leading)
  }
}

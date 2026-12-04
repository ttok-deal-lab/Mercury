//
//  CrewIntroTemplateCardView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 소개 템플릿 카드: 이름 + 대표 라벨, 본문 2줄. 오른쪽은 화면마다 다르다 (D7 >, D5 ⋯, E5 고르기).
struct CrewIntroTemplateCardView<Accessory: View>: View {

  let template: CrewIntroTemplate
  /// 수정일과 사용 수 줄 (D5)
  var footer: String?
  @ViewBuilder let accessory: () -> Accessory

  var body: some View {
    HStack(alignment: .top, spacing: 12) {
      VStack(alignment: .leading, spacing: 6) {
        HStack(spacing: 6) {
          Text(template.name)
            .fonts(.bodySmallBold)
            .foregroundStyle(Asset.Colors.neutral.color)
            .lineLimit(1)

          if template.isRepresentative {
            CrewStatusLabelView(title: L10n.crewTemplateRepresentative, tone: .primary)
          }
        }

        Text(template.renderedContent)
          .fonts(.bodyMicroRegular)
          .foregroundStyle(Asset.Colors.neutralSubtle.color)
          .lineLimit(2)
          .multilineTextAlignment(.leading)

        if let footer {
          Text(footer)
            .fonts(.captionLargeMedium)
            .foregroundStyle(Asset.Colors.neutralMuted.color)
        }
      }

      Spacer(minLength: 0)

      accessory()
    }
    .padding(16)
    .overlay {
      RoundedRectangle(cornerRadius: 8)
        .stroke(Asset.Colors.gray100BorderDefault.color, lineWidth: 1)
    }
    .contentShape(Rectangle())
  }
}

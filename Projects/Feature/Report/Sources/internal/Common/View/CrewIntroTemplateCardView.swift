//
//  CrewIntroTemplateCardView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 소개 템플릿 카드: 이름 + 대표 라벨, 본문, 아래 수정일과 사용 수 (피그마 D5, E5 템플릿 카드).
/// 오른쪽은 화면마다 다르다 (D7 >, D5 ⋯, E5 고르기). E4 크루장 소개, E5 이전 크루 소개도 같은 카드로 보여준다.
struct CrewIntroTemplateCardView<Accessory: View>: View {

  let title: String
  let content: String
  let isRepresentative: Bool
  /// 예) 10.12(월) 수정
  var updatedText: String?
  /// 예) 크루 6개에 사용
  var usageText: String?
  var contentLineLimit: Int = 2
  /// E5 에서 고른 카드는 파란 테두리
  var isSelected: Bool = false
  @ViewBuilder let accessory: () -> Accessory

  var body: some View {
    HStack(alignment: .top, spacing: 12) {
      VStack(alignment: .leading, spacing: 10) {
        if !title.isEmpty || isRepresentative {
          HStack(spacing: 12) {
            Text(title)
              .fonts(.bodyMediumBold)
              .foregroundStyle(Asset.Colors.neutral.color)
              .lineLimit(1)

            if isRepresentative {
              CrewStatusLabelView(title: L10n.crewTemplateRepresentative, tone: .primary)
            }
          }
        }

        Text(content)
          .fonts(.bodyMiniRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
          .lineLimit(contentLineLimit)
          .multilineTextAlignment(.leading)

        if updatedText != nil || usageText != nil {
          footer
            .padding(.top, 2)
        }
      }

      Spacer(minLength: 0)

      accessory()
    }
    .padding(16)
    .background(Asset.Colors.neutralWhite.color)
    .clipShape(RoundedRectangle(cornerRadius: 12))
    .overlay {
      RoundedRectangle(cornerRadius: 12)
        .stroke(isSelected ? Asset.Colors.primary.color : Asset.Colors.gray150.color, lineWidth: isSelected ? 1.5 : 1)
    }
    .contentShape(Rectangle())
  }

  // MARK: - private method

  /// 수정일은 진하게, 사용 수는 옅게 (피그마 E5)
  private var footer: some View {
    let updated = Text(updatedText ?? "")
      .foregroundStyle(Asset.Colors.neutralSubtler.color)
    let usage = Text(usageText.map { (updatedText == nil ? "" : "   ") + $0 } ?? "")
      .foregroundStyle(Asset.Colors.neutralSubtle.color)
    return (updated + usage)
      .fonts(.bodyMicroRegular)
  }
}

extension CrewIntroTemplateCardView {
  /// 템플릿 그대로. showsFooter 면 수정일과 사용 수 줄을 붙인다.
  init(
    template: CrewIntroTemplate,
    showsFooter: Bool = false,
    isSelected: Bool = false,
    @ViewBuilder accessory: @escaping () -> Accessory
  ) {
    self.init(
      title: template.name,
      content: template.renderedContent,
      isRepresentative: template.isRepresentative,
      updatedText: showsFooter ? CrewFormat.templateUpdated(template) : nil,
      usageText: showsFooter ? CrewFormat.templateUsage(template) : nil,
      isSelected: isSelected,
      accessory: accessory
    )
  }
}

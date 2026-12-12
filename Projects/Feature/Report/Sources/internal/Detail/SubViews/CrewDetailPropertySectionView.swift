//
//  CrewDetailPropertySectionView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 대상 물건: 경매 물건 카드(방문 순서)와 경매 물건이 아닌 대상을 적은 글
struct CrewDetailPropertySectionView: View {

  let properties: [CrewProperty]
  let targetNote: String?
  let onSelect: (CrewProperty) -> Void

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      CrewDetailSectionHeaderView(
        title: L10n.crewDetailTabProperty,
        count: properties.isEmpty ? nil : properties.count,
        trailingText: properties.count > 1 ? L10n.crewDetailVisitOrder : nil
      )

      VStack(spacing: 32) {
        ForEach(properties) { property in
          Button {
            onSelect(property)
          } label: {
            CrewDetailPropertyCardView(property: property)
          }
        }
      }

      if let targetNote, !targetNote.isEmpty {
        VStack(alignment: .leading, spacing: 6) {
          Text(L10n.crewDetailTargetNote)
            .fonts(.bodyMicroBold)
            .foregroundStyle(Asset.Colors.neutralSubtle.color)

          Text(targetNote)
            .fonts(.bodyMiniRegular)
            .lineSpacing(2)
            .foregroundStyle(Asset.Colors.neutral.color)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Asset.Colors.neutralLight.color)
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .padding(.top, properties.isEmpty ? 0 : 8)
      }
    }
    .padding(.horizontal, 20)
    .padding(.bottom, 24)
  }
}

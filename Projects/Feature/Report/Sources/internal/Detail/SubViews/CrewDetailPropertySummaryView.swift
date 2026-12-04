//
//  CrewDetailPropertySummaryView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 첫 화면의 대상 물건 요약. 방문 순서대로 옆으로 넘겨 본다.
struct CrewDetailPropertySummaryView: View {

  let properties: [CrewProperty]
  let onSelect: (CrewProperty) -> Void

  var body: some View {
    VStack(alignment: .leading, spacing: 8) {
      Text(L10n.crewDetailPropertySummary(properties.count))
        .fonts(.bodyMicroRegular)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
        .padding(.horizontal, 20)

      ScrollView(.horizontal, showsIndicators: false) {
        HStack(spacing: 8) {
          ForEach(properties) { property in
            Button {
              onSelect(property)
            } label: {
              CrewDetailPropertySummaryItemView(property: property)
            }
          }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 1)
      }
    }
  }
}

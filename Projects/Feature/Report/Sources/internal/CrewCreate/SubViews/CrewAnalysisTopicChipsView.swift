//
//  CrewAnalysisTopicChipsView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 분석할 내용 칩 (여러 개 고름). 고른 칩은 검정 바탕
struct CrewAnalysisTopicChipsView: View {

  let selected: Set<CrewAnalysisTopicType>
  let onToggle: (CrewAnalysisTopicType) -> Void

  var body: some View {
    CrewFlowLayout(spacing: 8, lineSpacing: 8) {
      ForEach(CrewAnalysisTopicType.allCases, id: \.self) { topic in
        let isSelected = selected.contains(topic)
        Button {
          onToggle(topic)
        } label: {
          Text(topic.title)
            .fonts(.bodyMiniRegular)
            .foregroundStyle(isSelected ? Asset.Colors.neutralWhite.color : Asset.Colors.neutral.color)
            .padding(.horizontal, 12)
            .frame(height: 34)
            .background(isSelected ? Asset.Colors.neutral.color : Asset.Colors.neutralWhite.color)
            .clipShape(Capsule())
            .overlay {
              if !isSelected {
                Capsule()
                  .stroke(Asset.Colors.neutralMuted.color, lineWidth: 1)
              }
            }
        }
      }
    }
  }
}

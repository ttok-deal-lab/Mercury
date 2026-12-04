//
//  CrewSearchSuggestionListView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 자동완성 (A8). 지역, 크루, 크루장 순으로 묶고 결과가 없는 묶음은 감춘다.
struct CrewSearchSuggestionListView: View {

  let suggestions: CrewSearchSuggestions
  /// 일치 부분을 강조할 검색어
  let keyword: String
  let onSelect: (CrewSearchSuggestion) -> Void

  var body: some View {
    ScrollView(.vertical) {
      VStack(alignment: .leading, spacing: .zero) {
        group(title: L10n.reportCrewListRegion, items: suggestions.regions)
        group(title: L10n.crewSearchGroupCrew, items: suggestions.schedules)
        group(title: L10n.crewSearchGroupLeader, items: suggestions.leaders)
      }
      .padding(.top, 8)
    }
    .scrollDismissesKeyboard(.immediately)
  }

  // MARK: - private method

  @ViewBuilder
  private func group(title: String, items: [CrewSearchSuggestion]) -> some View {
    if !items.isEmpty {
      Text(title)
        .fonts(.bodyMicroMedium)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
        .padding(.horizontal, 20)
        .padding(.top, 16)
        .padding(.bottom, 4)

      ForEach(Array(items.enumerated()), id: \.offset) { _, item in
        Button {
          onSelect(item)
        } label: {
          CrewSearchSuggestionRowView(suggestion: item, keyword: keyword)
        }
      }
    }
  }
}

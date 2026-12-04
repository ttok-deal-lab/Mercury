//
//  ReportCrewSortSheetView.swift
//  Report
//
//  Created by 최수훈 on 10/25/26.
//

import SwiftUI

import UIComponent

/// 정렬 시트. 항목을 누르면 바로 적용된다.
struct ReportCrewSortSheetView: View {

  /// 목록은 6개, 검색 결과는 정확도순을 더한 7개
  let options: [ReportCrewSortType]
  let selectedSort: ReportCrewSortType
  let onSelect: (ReportCrewSortType) -> Void

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      Text(L10n.searchFilterSort)
        .fonts(.titleLargeBold)
        .foregroundStyle(Asset.Colors.neutral.color)
        .padding(.horizontal, 20)
        .padding(.top, 8)
        .padding(.bottom, 16)

      ForEach(options, id: \.self) { sort in
        let isSelected = sort == selectedSort
        Button {
          onSelect(sort)
        } label: {
          HStack(spacing: .zero) {
            Text(sort.title)
              .fonts(.bodyLargeMedium)
              .foregroundStyle(Asset.Colors.neutral.color)

            Spacer()

            ReportCrewCheckIconView(isSelected: isSelected)
          }
          .padding(.horizontal, 20)
          .frame(height: 56)
          .background(isSelected ? Asset.Colors.neutralLight.color : .clear)
          .contentShape(Rectangle())
        }
      }
    }
    .dynamicSheet()
  }
}

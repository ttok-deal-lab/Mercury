//
//  ReportCrewVisitDateSheetView.swift
//  Report
//
//  Created by 최수훈 on 10/25/26.
//

import SwiftUI

import UIComponent

/// 임장일 시트. 빠른 선택 또는 달력으로 기간을 고르고, 버튼을 눌러야 적용된다.
struct ReportCrewVisitDateSheetView: View {

  @State private var modelData: ReportCrewVisitDateModelData
  let applyTitle: String
  /// 고르는 중인 기간이 바뀔 때마다 불린다 (하단 버튼 건수 갱신용).
  let onChange: (ReportCrewDateRange?) -> Void
  let onApply: (ReportCrewDateRange?) -> Void

  init(
    initialRange: ReportCrewDateRange?,
    calendar: Calendar,
    applyTitle: String,
    onChange: @escaping (ReportCrewDateRange?) -> Void,
    onApply: @escaping (ReportCrewDateRange?) -> Void
  ) {
    self._modelData = State(initialValue: ReportCrewVisitDateModelData(initialRange: initialRange, calendar: calendar))
    self.applyTitle = applyTitle
    self.onChange = onChange
    self.onApply = onApply
  }

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      ReportCrewSheetHeaderView(title: L10n.reportCrewListVisitDate) {
        modelData.reset()
      }

      ChipsContainerView(
        selectedChipIDs: quickSelection,
        items: ReportCrewDateQuickType.allCases.enumerated().map { index, quick in
          ChipsType(id: quick.title, title: quick.title, priority: index)
        }
      )

      ReportCrewRangeCalendarView(modelData: modelData)
        .padding(.horizontal, 20)

      MercuryButton(applyTitle) {
        onApply(modelData.selectedRange)
      }
      .padding(.horizontal, 20)
      .padding(.vertical, 12)
      .padding(.top, 12)
    }
    .dynamicSheet()
    .onChange(of: modelData.selectedRange, initial: true) {
      onChange(modelData.selectedRange)
    }
  }

  // MARK: - private method

  /// 빠른 선택은 하나만 고른다. 다시 누르면 기간을 지운다.
  private var quickSelection: Binding<Set<String>> {
    Binding(
      get: {
        Set(ReportCrewDateQuickType.allCases.filter { modelData.isQuickSelected($0) }.map(\.title))
      },
      set: { newValue in
        if let picked = ReportCrewDateQuickType.allCases.first(where: { newValue.contains($0.title) && !modelData.isQuickSelected($0) }) {
          modelData.selectQuick(picked)
        } else {
          modelData.reset()
        }
      }
    )
  }
}

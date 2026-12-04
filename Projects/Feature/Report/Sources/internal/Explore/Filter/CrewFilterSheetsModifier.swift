//
//  CrewFilterSheetsModifier.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 필터 칩과 정렬 버튼이 여는 시트 4종을 화면에 붙인다.
struct CrewFilterSheetsModifier: ViewModifier {

  @Bindable var filter: CrewFilterModelData

  func body(content: Content) -> some View {
    content
      .sheet(item: $filter.activeSheet) { sheet in
        switch sheet {
        case .sort:
          ReportCrewSortSheetView(options: filter.sortOptions, selectedSort: filter.selectedSort) { sort in
            filter.activeSheet = nil
            Task { await filter.selectSort(sort) }
          }
        case .region:
          ReportCrewRegionSheetView(
            regions: filter.regions.map(\.selectItem),
            focusedRegionID: filter.focusedRegionID,
            selections: filter.regionDraft,
            applyTitle: filter.applyTitle,
            onFocusRegion: { filter.focusRegion(id: $0) },
            onToggle: { filter.toggleRegion($0) },
            onReset: { filter.resetRegionDraft() },
            onApply: {
              filter.activeSheet = nil
              Task { await filter.applyRegion() }
            }
          )
        case .fee:
          ReportCrewFeeSheetView(
            initialRange: filter.feeRange,
            applyTitle: filter.applyTitle,
            onChange: { filter.previewFee($0) },
            onApply: { range in
              filter.activeSheet = nil
              Task { await filter.applyFee(range) }
            }
          )
        case .visitDate:
          ReportCrewVisitDateSheetView(
            initialRange: filter.visitDateRange,
            calendar: filter.calendar,
            applyTitle: filter.applyTitle,
            onChange: { filter.previewVisitDate($0) },
            onApply: { range in
              filter.activeSheet = nil
              Task { await filter.applyVisitDate(range) }
            }
          )
        }
      }
  }
}

extension View {
  func crewFilterSheets(_ filter: CrewFilterModelData) -> some View {
    modifier(CrewFilterSheetsModifier(filter: filter))
  }
}

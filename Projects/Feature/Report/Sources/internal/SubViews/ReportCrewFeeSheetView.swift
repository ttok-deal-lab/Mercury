//
//  ReportCrewFeeSheetView.swift
//  Report
//
//  Created by 최수훈 on 10/25/26.
//

import SwiftUI

import AppFoundation
import UIComponent

/// 참가비 시트 (A5). 버튼을 눌러야 적용된다.
struct ReportCrewFeeSheetView: View {

  @State private var priceRange: ClosedRange<Double>
  let applyTitle: String
  /// 고르는 중인 범위가 바뀔 때마다 불린다 (하단 버튼 건수 갱신용).
  let onChange: (ReportCrewFeeRange) -> Void
  let onApply: (ReportCrewFeeRange) -> Void

  init(
    initialRange: ReportCrewFeeRange?,
    applyTitle: String,
    onChange: @escaping (ReportCrewFeeRange) -> Void,
    onApply: @escaping (ReportCrewFeeRange) -> Void
  ) {
    let range = initialRange ?? .all
    self._priceRange = State(initialValue: Double(range.lower)...Double(range.upper))
    self.applyTitle = applyTitle
    self.onChange = onChange
    self.onApply = onApply
  }

  private var feeRange: ReportCrewFeeRange {
    ReportCrewFeeRange(lower: Int(priceRange.lowerBound), upper: Int(priceRange.upperBound))
  }

  /// 빠른 선택은 하나만 고른다. 다시 누르면 전체로 돌아간다.
  private var quickSelection: Binding<Set<String>> {
    Binding(
      get: {
        Set(ReportCrewFeeQuickType.allCases.filter { $0.range == feeRange }.map(\.title))
      },
      set: { newValue in
        let picked = ReportCrewFeeQuickType.allCases.first { newValue.contains($0.title) && $0.range != feeRange }
        priceRange = Self.doubleRange(picked?.range ?? .all)
      }
    )
  }

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      ReportCrewSheetHeaderView(title: L10n.reportCrewListFee) {
        priceRange = Self.doubleRange(.all)
      }

      PriceRangeSlider(
        range: $priceRange,
        bounds: Self.doubleRange(.all),
        step: Double(ReportCrewFeeRange.step),
        trackHeight: 4,
        thumbSize: 24,
        thumbBorderWidth: 2,
        upperBoundLabel: L10n.reportCrewListFeeOver(ReportCrewFeeRange.bounds.upperBound.toKoreanFullWon)
      )

      ChipsContainerView(
        selectedChipIDs: quickSelection,
        items: ReportCrewFeeQuickType.allCases.enumerated().map { index, quick in
          ChipsType(id: quick.title, title: quick.title, priority: index)
        }
      )

      MercuryButton(applyTitle) {
        onApply(feeRange)
      }
      .padding(.horizontal, 20)
      .padding(.vertical, 12)
    }
    .dynamicSheet()
    .onChange(of: priceRange, initial: true) {
      onChange(feeRange)
    }
  }

  // MARK: - private method

  private static func doubleRange(_ range: ReportCrewFeeRange) -> ClosedRange<Double> {
    Double(range.lower)...Double(range.upper)
  }
}

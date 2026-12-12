//
//  CrewDatePickerSheetView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 날짜 고르기 시트 (임장일, 모집 시작 예약일, 모집 마감일). 고를 수 있는 범위를 넘는 날은 막는다.
struct CrewDatePickerSheetView: View {

  @State private var date: Date
  private let range: ClosedRange<Date>
  private let onConfirm: (Date) -> Void

  init(initialDate: Date?, range: ClosedRange<Date>, onConfirm: @escaping (Date) -> Void) {
    let initial = initialDate ?? range.lowerBound
    _date = State(initialValue: min(max(initial, range.lowerBound), range.upperBound))
    self.range = range
    self.onConfirm = onConfirm
  }

  var body: some View {
    VStack(spacing: 16) {
      DatePicker("", selection: $date, in: range, displayedComponents: .date)
        .datePickerStyle(.graphical)
        .labelsHidden()
        .environment(\.locale, CrewFormat.locale)
        .environment(\.calendar, CrewFormat.calendar)

      CrewButtonView(title: L10n.commonConfirm) {
        onConfirm(date)
      }
    }
    .padding(.horizontal, 20)
    .padding(.top, 20)
    .presentationDetents([.medium, .large])
  }
}

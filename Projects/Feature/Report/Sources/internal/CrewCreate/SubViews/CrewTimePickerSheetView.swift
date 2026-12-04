//
//  CrewTimePickerSheetView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 임장 시작·끝 시간 고르기 시트 (0시부터 분으로 주고받는다)
struct CrewTimePickerSheetView: View {

  @State private var time: Date
  private let onConfirm: (Int) -> Void

  init(minutes: Int, onConfirm: @escaping (Int) -> Void) {
    let calendar = CrewFormat.calendar
    let base = calendar.startOfDay(for: Date())
    _time = State(initialValue: calendar.date(byAdding: .minute, value: minutes, to: base) ?? base)
    self.onConfirm = onConfirm
  }

  var body: some View {
    VStack(spacing: 16) {
      DatePicker("", selection: $time, displayedComponents: .hourAndMinute)
        .datePickerStyle(.wheel)
        .labelsHidden()
        .environment(\.locale, Locale(identifier: "en_GB"))
        .environment(\.calendar, CrewFormat.calendar)

      CrewButtonView(title: L10n.commonConfirm) {
        let components = CrewFormat.calendar.dateComponents([.hour, .minute], from: time)
        onConfirm((components.hour ?? 0) * 60 + (components.minute ?? 0))
      }
    }
    .padding(.horizontal, 20)
    .padding(.top, 20)
    .presentationDetents([.height(340)])
  }
}

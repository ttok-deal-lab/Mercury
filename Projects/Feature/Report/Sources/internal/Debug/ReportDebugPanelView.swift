//
//  ReportDebugPanelView.swift
//  Report
//
//  Created by 최수훈 on 11/2/26.
//

#if DEBUG
import SwiftUI

import Domain
import UIComponent

/// 서버에 없는 상태를 바꿔 보는 DEBUG 패널. 화면 문구가 아니라 개발용이라 L10n 을 쓰지 않는다.
struct ReportDebugPanelView: View {

  /// 배너 크루장 상태. 목록 화면만 넘긴다.
  var crewLeaderStatus: Binding<CrewLeaderStatusType?>?
  @State private var isPresented = false
  private let options = ReportDebugOptions.shared

  var body: some View {
    HStack(spacing: 8) {
      Button {
        isPresented = true
      } label: {
        Text("DEBUG 상태 변경")
          .fonts(.captionLargeMedium)
          .foregroundStyle(Asset.Colors.critical.color)
          .padding(.horizontal, 10)
          .padding(.vertical, 6)
          .background(Asset.Colors.warningLight.color)
          .clipShape(RoundedRectangle(cornerRadius: 6))
      }

      Spacer()
    }
    .padding(.horizontal, 20)
    .padding(.top, 8)
    .sheet(isPresented: $isPresented) {
      NavigationStack {
        Form {
          if let crewLeaderStatus {
            Section("크루장 상태 (배너)") {
              Picker("crewLeaderStatus", selection: crewLeaderStatus) {
                Text("NONE (미신청)").tag(CrewLeaderStatusType?.none)
                ForEach(CrewLeaderStatusType.allCases, id: \.self) { status in
                  Text(status.rawValue).tag(CrewLeaderStatusType?.some(status))
                }
              }
            }
          }

          Section("서버 API 없음") {
            Toggle("소개 템플릿 개수 (#326)", isOn: optionalBinding(\.templateCount, defaultValue: 3))
            Toggle("정산 예정 금액 (#332)", isOn: optionalBinding(\.expectedSettlement, defaultValue: 215_820))
          }
        }
        .navigationTitle("DEBUG")
        .navigationBarTitleDisplayMode(.inline)
      }
      .presentationDetents([.medium, .large])
    }
  }

  private func optionalBinding(_ keyPath: ReferenceWritableKeyPath<ReportDebugOptions, Int?>, defaultValue: Int) -> Binding<Bool> {
    Binding(
      get: { options[keyPath: keyPath] != nil },
      set: { options[keyPath: keyPath] = $0 ? defaultValue : nil }
    )
  }
}
#endif

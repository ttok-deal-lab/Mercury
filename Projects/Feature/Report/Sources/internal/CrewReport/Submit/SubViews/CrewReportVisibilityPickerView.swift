//
//  CrewReportVisibilityPickerView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 공개 범위 고르기 (전체 공개, 크루원만). 고른 쪽은 primary 테두리와 글자
struct CrewReportVisibilityPickerView: View {

  @Binding var selection: CrewReportVisibilityType

  var body: some View {
    HStack(spacing: 6) {
      ForEach(CrewReportVisibilityType.allCases, id: \.self) { visibility in
        option(visibility)
      }
    }
  }

  // MARK: - private method

  private func option(_ visibility: CrewReportVisibilityType) -> some View {
    let isSelected = selection == visibility
    return Button {
      selection = visibility
    } label: {
      Text(visibility.title)
        .fonts(isSelected ? .bodySmallBold : .bodySmallRegular)
        .foregroundStyle(isSelected ? Asset.Colors.primary.color : Asset.Colors.neutral.color)
        .frame(maxWidth: .infinity)
        .frame(height: 50)
        .background(Asset.Colors.neutralWhite.color)
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .overlay {
          RoundedRectangle(cornerRadius: 8)
            .stroke(isSelected ? Asset.Colors.primary.color : Asset.Colors.neutralMuted.color, lineWidth: 1)
        }
    }
    .buttonStyle(.plain)
  }
}

//
//  CrewRecruitStartOptionView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 모집 시작: 바로 시작 / 예약 두 버튼
struct CrewRecruitStartOptionView: View {

  let selected: CrewRecruitStartType
  let onSelect: (CrewRecruitStartType) -> Void

  var body: some View {
    HStack(spacing: 6) {
      option(.immediate, title: L10n.crewCreateRecruitNow)
      option(.reserved, title: L10n.crewCreateRecruitReserve)
    }
  }

  // MARK: - private method

  private func option(_ type: CrewRecruitStartType, title: String) -> some View {
    let isSelected = selected == type
    return Button {
      onSelect(type)
    } label: {
      Text(title)
        .fonts(.bodyMiniBold)
        .foregroundStyle(isSelected ? Asset.Colors.primary.color : Asset.Colors.neutralSubtler.color)
        .frame(maxWidth: .infinity, minHeight: 48)
        .background(Asset.Colors.neutralWhite.color)
        .overlay {
          RoundedRectangle(cornerRadius: 8)
            .stroke(isSelected ? Asset.Colors.primary.color : Asset.Colors.neutralMuted.color, lineWidth: 1)
        }
        .contentShape(Rectangle())
    }
  }
}

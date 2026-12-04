//
//  CrewManageSummaryView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 모집 관리 요약 상자: 위 흰 칸 '크루원 5/10명', 아래 회색 칸 정보 줄 (테두리 #E7EDF0, r8)
struct CrewManageSummaryView: View {

  let seatText: String
  let rows: [CrewManageInfoRow]

  var body: some View {
    VStack(spacing: .zero) {
      HStack {
        Text(L10n.reportLeaderCenterCrewMember)
          .fonts(.bodySmallRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)

        Spacer(minLength: 12)

        Text(seatText)
          .fonts(.titleMediumBold)
          .foregroundStyle(Asset.Colors.neutral.color)
      }
      .padding(.horizontal, 16)
      .frame(height: 56)
      .background(Asset.Colors.neutralWhite.color)

      if !rows.isEmpty {
        VStack(spacing: 14) {
          ForEach(rows) { row in
            HStack(alignment: .top, spacing: 12) {
              Text(row.label)
                .fonts(.bodySmallRegular)
                .foregroundStyle(Asset.Colors.neutralSubtler.color)

              Spacer(minLength: 0)

              Text(row.value)
                .fonts(row.isEmphasized ? .bodySmallBold : .bodySmallRegular)
                .foregroundStyle(row.isEmphasized ? Asset.Colors.neutral.color : Asset.Colors.neutralSubtler.color)
                .multilineTextAlignment(.trailing)
            }
          }
        }
        .padding(16)
        .frame(maxWidth: .infinity)
        .background(Asset.Colors.neutralLight.color)
      }
    }
    .clipShape(RoundedRectangle(cornerRadius: 8))
    .overlay {
      RoundedRectangle(cornerRadius: 8)
        .stroke(Asset.Colors.gray150.color, lineWidth: 1)
    }
  }
}

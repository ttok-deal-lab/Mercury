//
//  CrewReportTargetRadioRowView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 보고서 대상 한 줄: 라디오, 대상 이름(Regular 16), 그 밖의 임장 대상이면 그 글(Regular 14)
struct CrewReportTargetRadioRowView: View {
  let target: CrewReportTargetOption
  let isSelected: Bool
  let onTap: () -> Void

  var body: some View {
    Button(action: onTap) {
      HStack(alignment: .top, spacing: 8) {
        radioIcon()
          .frame(width: 24, height: 24)
        VStack(alignment: .leading, spacing: 2) {
          Text(target.title)
            .fonts(.bodyMediumRegular)
            .foregroundStyle(Asset.Colors.neutral.color)
            .lineLimit(1)
          if let note = target.note {
            Text(note)
              .fonts(.bodyMiniRegular)
              .foregroundStyle(Asset.Colors.neutralSubtler.color)
              .multilineTextAlignment(.leading)
          }
        }
        .padding(.top, 1)
        Spacer(minLength: 0)
      }
      .padding(.vertical, 7)
      .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
  }

  /// 피그마 Controls/Radio: 고름 = 파란 원에 흰 체크(탈퇴 화면 확인 표시와 같은 에셋), 안 고름 = 흰 원에 #CFD6D9 테두리
  @ViewBuilder
  private func radioIcon() -> some View {
    if isSelected {
      Asset.Images.successBlue.image
        .resizable()
    } else {
      Circle()
        .fill(Asset.Colors.neutralWhite.color)
        .overlay {
          Circle().stroke(Asset.Colors.neutralMuted.color, lineWidth: 1.5)
        }
        .frame(width: 20, height: 20)
    }
  }
}

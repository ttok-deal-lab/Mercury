//
//  CrewDetailMemberReportRowView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 크루원 보고서 한 줄: 작성자, 대상, 공개 범위 라벨. 누르면 보고서 보기(C8-3)
struct CrewDetailMemberReportRowView: View {

  let report: CrewReport
  let onTap: () -> Void

  var body: some View {
    Button(action: onTap) {
      HStack(spacing: 12) {
        Asset.Images.person.image
          .renderingMode(.template)
          .resizable()
          .scaledToFit()
          .foregroundStyle(Asset.Colors.neutralSubtle.color)
          .padding(9)
          .frame(width: 40, height: 40)
          .background(Asset.Colors.neutralWeak.color)
          .clipShape(Circle())

        VStack(alignment: .leading, spacing: 2) {
          Text(report.nickname ?? "")
            .fonts(.bodyMediumRegular)
            .foregroundStyle(Asset.Colors.neutral.color)
            .lineLimit(1)

          Text(report.targetName ?? L10n.crewDetailTargetNote)
            .fonts(.bodyMiniRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
            .lineLimit(1)
        }

        Spacer(minLength: 8)

        CrewStatusLabelView(title: report.visibility.title, tone: .neutral)
      }
      .frame(height: 60)
      .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
  }
}

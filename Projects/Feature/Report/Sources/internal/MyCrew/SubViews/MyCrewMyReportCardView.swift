//
//  MyCrewMyReportCardView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 올린 보고서 카드 (C2-5): 대상, 공개 범위, 제목, 크루, 제출일. 누르면 보고서 보기(C8-3)
struct MyCrewMyReportCardView: View {

  let report: CrewReport
  let action: () -> Void

  var body: some View {
    Button(action: action) {
      VStack(alignment: .leading, spacing: .zero) {
        HStack(spacing: 8) {
          if let targetName = report.targetName?.trimmedOrNil {
            CrewStatusLabelView(title: targetName, tone: .neutral)
          }

          Spacer(minLength: 0)

          CrewStatusLabelView(title: report.visibility.viewerTitle, tone: .neutral)
        }

        Text(report.title)
          .fonts(.bodyMediumBold)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)
          .padding(.top, 12)

        if let scheduleTitle = report.scheduleTitle?.trimmedOrNil {
          Text(scheduleTitle)
            .fonts(.bodyMiniRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
            .lineLimit(1)
            .padding(.top, 8)
        }

        if let createdAt = report.createdAt {
          Text(L10n.crewMycrewReportSubmitted(CrewFormat.shortDate(createdAt)))
            .fonts(.bodyMiniRegular)
            .foregroundStyle(Asset.Colors.neutral.color)
            .padding(.top, 4)
        }
      }
      .padding(16)
      .frame(maxWidth: .infinity, alignment: .leading)
      .background(Asset.Colors.neutralWhite.color)
      .clipShape(RoundedRectangle(cornerRadius: 12))
      .overlay {
        RoundedRectangle(cornerRadius: 12)
          .stroke(Asset.Colors.gray150.color, lineWidth: 1)
      }
      .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
  }
}

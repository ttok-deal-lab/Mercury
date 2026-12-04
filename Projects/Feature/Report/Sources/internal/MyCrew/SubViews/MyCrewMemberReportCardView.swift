//
//  MyCrewMemberReportCardView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 내 크루 '올린 보고서' 카드 (C2-5): 대상, 공개 범위, 제목, 크루, 제출일과 적립. 누르면 보고서 보기(C8-3)
struct MyCrewMemberReportCardView: View {

  let report: CrewReport
  /// 크루당 1회 주는 제출 리워드를 받은 보고서
  let showsReward: Bool
  let onTap: () -> Void

  /// 크루원 보고서 첫 제출 리워드 (정책: 크루당 1회 2,000P)
  private static var rewardPoint: Int { 2_000 }

  var body: some View {
    Button(action: onTap) {
      VStack(alignment: .leading, spacing: .zero) {
        HStack(spacing: 8) {
          CrewStatusLabelView(title: report.targetName ?? L10n.crewDetailTargetNote, tone: .neutral)
          Spacer(minLength: 0)
          CrewStatusLabelView(title: report.visibility.title, tone: .neutral)
        }
        .padding(.bottom, 12)

        Text(report.title)
          .fonts(.bodyLargeBold)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)

        if let scheduleTitle = report.scheduleTitle, !scheduleTitle.isEmpty {
          Text(scheduleTitle)
            .fonts(.bodyMiniRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
            .lineLimit(1)
            .padding(.top, 6)
        }

        // 정보 구분은 기호 없이 글자 굵기와 간격으로 한다.
        HStack(spacing: 8) {
          if let createdAt = report.createdAt {
            Text(L10n.crewMycrewReportSubmitted(CrewFormat.shortDate(createdAt)))
              .fonts(.bodyMiniMedium)
              .foregroundStyle(Asset.Colors.neutral.color)
          }
          if showsReward {
            Text(L10n.crewDetailReportRewardDone(CrewFormat.point(Self.rewardPoint)))
              .fonts(.bodyMiniRegular)
              .foregroundStyle(Asset.Colors.neutralSubtler.color)
          }
        }
        .padding(.top, 4)
      }
      .frame(maxWidth: .infinity, alignment: .leading)
      .padding(16)
      .background(Asset.Colors.neutralWhite.color)
      .clipShape(RoundedRectangle(cornerRadius: 12))
      .overlay {
        RoundedRectangle(cornerRadius: 12)
          .stroke(Asset.Colors.neutralWeak.color, lineWidth: 1)
      }
      .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
  }
}

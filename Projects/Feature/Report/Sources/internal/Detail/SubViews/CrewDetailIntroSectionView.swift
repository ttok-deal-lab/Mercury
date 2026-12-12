//
//  CrewDetailIntroSectionView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 크루 소개: 소개 글, 분석할 내용, 모임 장소, 준비사항.
/// 모임 장소와 준비사항은 참가 확정한 사람에게만 서버가 내려준다.
struct CrewDetailIntroSectionView: View {

  let schedule: CrewSchedule

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      CrewDetailSectionHeaderView(title: L10n.crewDetailTabIntro)

      if let description = schedule.description, !description.isEmpty {
        Text(description)
          .fonts(.bodyMiniRegular)
          .lineSpacing(6)
          .foregroundStyle(Asset.Colors.neutral.color)
          .frame(maxWidth: .infinity, alignment: .leading)
          .padding(.bottom, 24)
      }

      VStack(spacing: 20) {
        if !schedule.analysisTopics.isEmpty {
          // 같은 종류 나열은 쉼표로 잇는다.
          CrewInfoRowView(
            label: L10n.crewDetailAnalysis,
            value: schedule.analysisTopics.map(\.title).joined(separator: ", ")
          )
        }

        restrictedRow(label: L10n.crewDetailPlace, value: schedule.meetingPlace)
        restrictedRow(label: L10n.crewDetailPreparation, value: schedule.operationNotice)
      }
    }
    .padding(.horizontal, 20)
    .padding(.bottom, 24)
  }

  // MARK: - private method

  /// 값이 없으면 아직 참가를 확정하지 않은 사람이다.
  private func restrictedRow(label: String, value: String?) -> some View {
    let isRevealed = value?.isEmpty == false
    return CrewInfoRowView(
      label: label,
      value: isRevealed ? (value ?? "") : L10n.crewDetailAfterConfirm,
      valueColor: isRevealed ? Asset.Colors.neutral.color : Asset.Colors.neutralMuted.color
    )
  }
}

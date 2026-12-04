//
//  ReportLeaderOperatingSectionView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 임장크루 탭 위쪽, 승인된 크루장이 크루를 만든 뒤 (D3-1): '운영 중인 크루 n', '크루장 센터', 마감이 가장 가까운 크루
struct ReportLeaderOperatingSectionView: View {

  let summary: CrewLeaderScheduleSummary
  let onCenter: () -> Void
  let onSelect: (CrewSchedule) -> Void

  var body: some View {
    VStack(alignment: .leading, spacing: 12) {
      HStack {
        Text(L10n.crewLeaderOperatingTitle(summary.operatingCount))
          .fonts(.bodyMediumBold)
          .foregroundStyle(Asset.Colors.neutral.color)

        Spacer()

        Button(action: onCenter) {
          HStack(spacing: 2) {
            Text(L10n.reportLeaderCenterTitle)
              .fonts(.bodyMicroMedium)
            Asset.Images.arrowRightNoShaftGray.image
              .resizable()
              .frame(width: 16, height: 16)
          }
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
        }
      }

      if let schedule = summary.closingSoon {
        Button {
          onSelect(schedule)
        } label: {
          ReportCrewItemView(item: ReportCrewItem(schedule: schedule), footer: .crewMember)
        }
      } else {
        Text(L10n.crewLeaderOperatingEmpty)
          .fonts(.bodySmallMedium)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
          .frame(maxWidth: .infinity)
          .padding(.vertical, 20)
      }
    }
    .padding(.horizontal, 20)
    .padding(.vertical, 16)
    .background(Asset.Colors.neutralWhite.color)
  }
}

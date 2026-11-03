//
//  ReportCrewFilterBarView.swift
//  Report
//
//  Created by 최수훈 on 10/25/26.
//

import SwiftUI

import UIComponent

struct ReportCrewFilterBarView: View {

  let isUpcomingIncluded: Bool
  /// 지역 칩에 보여줄 이름. 선택한 지역이 없으면 nil.
  let regionTitle: String?
  let feeTitle: String?
  let visitDateTitle: String?
  let onTapUpcoming: () -> Void
  let onTapRegion: () -> Void
  let onTapFee: () -> Void
  let onTapVisitDate: () -> Void

  var body: some View {
    ScrollView(.horizontal) {
      HStack(spacing: 6) {
        ReportCrewFilterChipView(
          title: L10n.reportCrewListUpcoming,
          isSelected: isUpcomingIncluded,
          showsCheck: true,
          showsChevron: false,
          onTap: onTapUpcoming
        )

        ReportCrewFilterChipView(
          title: regionTitle ?? L10n.reportCrewListRegion,
          isSelected: regionTitle != nil,
          onTap: onTapRegion
        )

        ReportCrewFilterChipView(
          title: feeTitle ?? L10n.reportCrewListFee,
          isSelected: feeTitle != nil,
          onTap: onTapFee
        )

        ReportCrewFilterChipView(
          title: visitDateTitle ?? L10n.reportCrewListVisitDate,
          isSelected: visitDateTitle != nil,
          onTap: onTapVisitDate
        )
      }
      .padding(.horizontal, 20)
      .padding(.vertical, 12)
    }
    .scrollIndicators(.hidden)
  }
}

//
//  SamplePropertyDetailView.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Report
import UIComponent

/// 매물 상세(A11) 흉내: 기존 매물 상세 자리 아래에 임장크루 섹션을 붙인다. 앱에서는 AuctionDetail 이 같은 섹션을 주입받는다.
struct SamplePropertyDetailView: View {
  let salesID: Int

  var body: some View {
    ScrollView {
      VStack(spacing: 0) {
        VStack(spacing: 6) {
          Text("기존 매물 상세 화면")
            .fonts(.bodyMediumBold)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
          Text("가격, 매각기일, 권리 정보는 그대로예요.")
            .fonts(.bodyMiniRegular)
            .foregroundStyle(Asset.Colors.neutralSubtle.color)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 96)
        .background(Asset.Colors.neutralLight.color)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .padding(.horizontal, 20)
        .padding(.vertical, 16)

        AuctionRelatedCrewSectionView(
          salesID: salesID,
          crewScheduleUsecase: SampleCrewScheduleUsecase.shared,
          crewReportUsecase: SampleCrewReportUsecase.shared
        )
      }
    }
  }
}

//
//  CrewDetailReportSectionView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 보고서. 임장이 끝나기 전에는 안내만 보여준다.
struct CrewDetailReportSectionView: View {

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      CrewDetailSectionHeaderView(title: L10n.crewDetailTabReport)

      Text(L10n.crewDetailReportEmpty)
        .fonts(.bodySmallMedium)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
        .frame(maxWidth: .infinity)
    }
    .padding(.horizontal, 20)
    .padding(.bottom, 24)
  }
}

//
//  ReportCrewApplyBannerView.swift
//  Report
//
//  Created by 최수훈 on 10/8/26.
//

import SwiftUI

import UIComponent

/// 크루장 배너 (D3): 제목, 안내, 오른쪽 버튼
struct ReportCrewApplyBannerView: View {
  
  let bannerType: ReportCrewLeaderBannerType
  let onTap: () -> Void
  
  var body: some View {
    HStack(alignment: .center, spacing: 12) {
      VStack(alignment: .leading, spacing: 4) {
        Text(bannerType.title)
          .fonts(.bodySmallBold)
          .foregroundStyle(Asset.Colors.neutral.color)
        
        Text(bannerType.description)
          .fonts(.bodySmallRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
          .lineLimit(2)
      }
      
      Spacer(minLength: 8)
      
      if let buttonTitle = bannerType.buttonTitle {
        CrewButtonView(
          title: buttonTitle,
          style: bannerType.isPrimaryButton ? .primary : .secondary,
          size: .small,
          isFullWidth: false,
          action: onTap
        )
      }
    }
    .padding(.horizontal, 20)
    .padding(.vertical, 16)
    .background(Asset.Colors.neutralWhite.color)
  }
}

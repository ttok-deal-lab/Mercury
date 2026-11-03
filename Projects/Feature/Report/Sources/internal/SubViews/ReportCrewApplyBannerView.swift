//
//  ReportCrewApplyBannerView.swift
//  Report
//
//  Created by 최수훈 on 10/8/26.
//

import SwiftUI

import UIComponent

/// 상단 배너. 크루장 신청 상태에 따라 문구와 버튼이 바뀐다. 버튼이 없는 상태는 안내만 보여준다.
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
      }
      
      Spacer()
      
      if let buttonTitle = bannerType.buttonTitle {
        Button {
          onTap()
        } label: {
          Text(buttonTitle)
            .fonts(.bodySmallMedium)
            .foregroundStyle(Asset.Colors.neutralWhite.color)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(Asset.Colors.primary.color)
            .clipShape(RoundedRectangle(cornerRadius: 8))
        }
      }
    }
    .padding(.horizontal, 20)
    .padding(.vertical, 16)
    .background(Asset.Colors.neutralWhite.color)
  }
}

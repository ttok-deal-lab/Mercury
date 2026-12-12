//
//  ReportDebugGalleryView.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

#if DEBUG
import SwiftUI

import UIComponent

/// 샘플 앱 전용. 모듈 안 공통 표기와 상태 매핑을 Figma v10 규칙 보드와 대조하기 위한 화면이다.
public struct ReportDebugGalleryView: View {

  private let page: ReportDebugGalleryPageType

  public init(page: ReportDebugGalleryPageType) {
    self.page = page
  }

  public var body: some View {
    ScrollView(.vertical) {
      VStack(alignment: .leading, spacing: 16) {
        Text(page.title)
          .fonts(.titleMediumBold)
          .foregroundStyle(Asset.Colors.neutral.color)

        switch page {
        case .format: ReportDebugFormatGalleryView()
        case .memberStates: ReportDebugMemberStateGalleryView()
        case .leaderStates: ReportDebugLeaderStateGalleryView()
        case .components: ReportDebugComponentGalleryView()
        }
      }
      .padding(20)
      .frame(maxWidth: .infinity, alignment: .leading)
    }
    .background(Asset.Colors.neutralWhite.color)
  }
}
#endif

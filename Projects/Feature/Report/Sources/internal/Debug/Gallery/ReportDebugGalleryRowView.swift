//
//  ReportDebugGalleryRowView.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

#if DEBUG
import SwiftUI

import UIComponent

/// 견본 화면의 한 줄: 왼쪽 설명, 오른쪽 실제 값
struct ReportDebugGalleryRowView<Content: View>: View {

  let caption: String
  @ViewBuilder let content: () -> Content

  var body: some View {
    VStack(alignment: .leading, spacing: 6) {
      Text(caption)
        .fonts(.captionLargeMedium)
        .foregroundStyle(Asset.Colors.neutralSubtle.color)
      content()
    }
    .frame(maxWidth: .infinity, alignment: .leading)
  }
}
#endif

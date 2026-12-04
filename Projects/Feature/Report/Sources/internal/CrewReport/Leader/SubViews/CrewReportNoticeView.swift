//
//  CrewReportNoticeView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 아이콘과 안내 글이 든 회색 상자 (정산 안내 C7-2, 무단 배포 안내 C8)
struct CrewReportNoticeView: View {

  let icon: Image
  let text: String

  var body: some View {
    HStack(alignment: .top, spacing: 8) {
      icon
        .renderingMode(.template)
        .resizable()
        .scaledToFit()
        .frame(width: 16, height: 16)
        .foregroundStyle(Asset.Colors.neutralSubtle.color)
        .padding(.top, 1)

      Text(text)
        .fonts(.bodyMiniRegular)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
        .frame(maxWidth: .infinity, alignment: .leading)
        .fixedSize(horizontal: false, vertical: true)
    }
    .padding(.horizontal, 16)
    .padding(.vertical, 12)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 8))
  }
}

//
//  CrewDetailNoticeRowView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 제목 아래 최신 크루장 공지 한 줄 (C3). 누르면 공지 전체(C3-1)로 간다.
struct CrewDetailNoticeRowView: View {

  let notice: CrewScheduleNotice
  let onTap: () -> Void

  var body: some View {
    Button(action: onTap) {
      HStack(spacing: 8) {
        CrewStatusLabelView(title: L10n.crewDetailNotice, tone: .primary)

        Text(notice.content)
          .fonts(.bodyMiniRegular)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)
          .frame(maxWidth: .infinity, alignment: .leading)

        Asset.Images.arrowRightNoShaftGray.image
          .resizable()
          .frame(width: 16, height: 16)
      }
      .padding(.horizontal, 16)
      .padding(.vertical, 13)
      .background(Asset.Colors.neutralLight.color)
      .clipShape(RoundedRectangle(cornerRadius: 8))
    }
    .buttonStyle(.plain)
  }
}

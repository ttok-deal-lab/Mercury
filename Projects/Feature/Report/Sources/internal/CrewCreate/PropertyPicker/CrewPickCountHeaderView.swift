//
//  CrewPickCountHeaderView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// '찜한 물건 12' 처럼 제목 + 굵은 건수, 오른쪽 'n/10 선택'
struct CrewPickCountHeaderView: View {

  let title: String
  let count: Int
  let selectedCount: Int

  var body: some View {
    HStack(spacing: 4) {
      Text(title)
        .fonts(.bodyMicroRegular)
        .foregroundStyle(Asset.Colors.neutral.color)
      Text(verbatim: "\(count)")
        .fonts(.bodyMicroBold)
        .foregroundStyle(Asset.Colors.neutral.color)

      Spacer(minLength: 0)

      Text(L10n.crewCreateSelectCount(selectedCount, CrewPropertySelection.maxCount))
        .fonts(.bodyMicroRegular)
        .foregroundStyle(Asset.Colors.primary.color)
    }
  }
}

//
//  CrewReportPageIndicatorView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 보고서 뷰어 아래 가운데 쪽 표시. 예) 1 / 12
struct CrewReportPageIndicatorView: View {

  let currentPage: Int
  let pageCount: Int

  var body: some View {
    Text("\(currentPage) / \(pageCount)")
      .fonts(.bodyMicroRegular)
      .foregroundStyle(Asset.Colors.neutralWhite.color)
      .monospacedDigit()
      .padding(.horizontal, 14)
      .frame(height: 28)
      .background(Asset.Colors.neutral.color.opacity(0.75))
      .clipShape(Capsule())
  }
}

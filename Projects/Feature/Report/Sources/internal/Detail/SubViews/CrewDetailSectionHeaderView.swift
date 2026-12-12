//
//  CrewDetailSectionHeaderView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 상세 섹션 제목. 예) 대상 물건 3 … 방문 순서대로
struct CrewDetailSectionHeaderView: View {

  let title: String
  /// 제목 뒤에 붙는 개수
  var count: Int?
  /// 오른쪽 보조 문구
  var trailingText: String?

  var body: some View {
    HStack(alignment: .firstTextBaseline, spacing: 4) {
      Text(title)
        .fonts(.titleMediumBold)
        .foregroundStyle(Asset.Colors.neutral.color)

      if let count {
        Text("\(count)")
          .fonts(.titleMediumBold)
          .foregroundStyle(Asset.Colors.neutral.color)
      }

      Spacer(minLength: 8)

      if let trailingText {
        Text(trailingText)
          .fonts(.bodyMicroRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
      }
    }
    .padding(.top, 24)
    .padding(.bottom, 20)
  }
}

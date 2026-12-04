//
//  CrewInfoRowView.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

import SwiftUI

import UIComponent

/// 정보 행: 라벨은 왼쪽 subtler, 값은 오른쪽 정렬 (16/22 M)
struct CrewInfoRowView: View {

  let label: String
  let value: String
  var valueColor: Color = Asset.Colors.neutral.color

  var body: some View {
    HStack(alignment: .top, spacing: 16) {
      Text(label)
        .fonts(.bodyMediumMedium)
        .foregroundStyle(Asset.Colors.neutralSubtler.color)

      Spacer(minLength: 0)

      Text(value)
        .fonts(.bodyMediumMedium)
        .foregroundStyle(valueColor)
        .multilineTextAlignment(.trailing)
    }
  }
}

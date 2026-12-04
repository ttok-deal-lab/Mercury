//
//  CrewLeaderSnsButtonView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// SNS 버튼. 크루장이 정한 이름을 보여주고 누르면 그 주소를 연다.
struct CrewLeaderSnsButtonView: View {

  let link: CrewSnsLink
  let action: () -> Void

  var body: some View {
    Button(action: action) {
      HStack(spacing: 6) {
        Image(systemName: "link")
          .font(.system(size: 11, weight: .semibold))
          .foregroundStyle(Asset.Colors.neutral.color)

        Text(link.name)
          .fonts(.bodyMiniMedium)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)
      }
      .padding(.leading, 14)
      .padding(.trailing, 15)
      .frame(height: 32)
      .background(Asset.Colors.neutralWeak.color)
      .clipShape(RoundedRectangle(cornerRadius: 8))
    }
  }
}

//
//  CrewLeaderCenterMenuRowView.swift
//  Report
//
//  Created by 최수훈 on 11/2/26.
//

import SwiftUI

import UIComponent

/// 크루장 센터 메뉴 행: 제목 + 오른쪽 값 + 화살표
struct CrewLeaderCenterMenuRowView: View {

  let title: String
  /// 값을 모르면 nil (화살표만)
  let value: String?
  let onTap: () -> Void

  var body: some View {
    Button {
      onTap()
    } label: {
      HStack(spacing: 4) {
        Text(title)
          .fonts(.bodyLargeMedium)
          .foregroundStyle(Asset.Colors.neutral.color)

        Spacer()

        if let value {
          Text(value)
            .fonts(.bodySmallRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
        }

        Asset.Images.arrowRightNoShaftGray.image
          .resizable()
          .frame(width: 20, height: 20)
      }
      .padding(.horizontal, 20)
      .frame(height: 56)
      .contentShape(Rectangle())
    }
  }
}

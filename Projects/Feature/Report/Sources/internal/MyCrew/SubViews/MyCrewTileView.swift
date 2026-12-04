//
//  MyCrewTileView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 내 크루 위쪽 타일 (완료된 임장, 올린 보고서, 크루장 보고서 수). 누르면 그 탭으로 간다.
struct MyCrewTileView: View {

  let title: String
  let count: Int
  let onTap: () -> Void

  var body: some View {
    Button(action: onTap) {
      VStack(spacing: 4) {
        Text(title)
          .fonts(.bodyMicroRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
          .lineLimit(1)

        Text("\(count)")
          .fonts(.titleMediumBold)
          .foregroundStyle(Asset.Colors.neutral.color)
      }
      .frame(maxWidth: .infinity)
      .padding(.vertical, 12)
      .background(Asset.Colors.neutralLight.color)
      .clipShape(RoundedRectangle(cornerRadius: 8))
    }
    .buttonStyle(.plain)
  }
}

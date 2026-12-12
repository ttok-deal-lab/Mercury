//
//  ReportCrewSheetHeaderView.swift
//  Report
//
//  Created by 최수훈 on 10/25/26.
//

import SwiftUI

import UIComponent

/// 필터 시트 상단: 제목 + 초기화(Redo)
struct ReportCrewSheetHeaderView: View {

  let title: String
  let onReset: () -> Void

  var body: some View {
    HStack(spacing: .zero) {
      Text(title)
        .fonts(.titleLargeBold)
        .foregroundStyle(Asset.Colors.neutral.color)

      Spacer()

      Button {
        onReset()
      } label: {
        Asset.Images.redo.image
          .resizable()
          .frame(width: 20, height: 20)
      }
    }
    .padding(.horizontal, 20)
    .padding(.bottom, 16)
  }
}

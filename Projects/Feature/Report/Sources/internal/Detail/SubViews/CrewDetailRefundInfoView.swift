//
//  CrewDetailRefundInfoView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 취소된 크루 상세(C2-4)의 환불 안내 상자: 환불 문장과 취소 사유
struct CrewDetailRefundInfoView: View {

  let refundText: String?
  let reasonText: String?

  var body: some View {
    HStack(alignment: .top, spacing: 10) {
      // 앱 에셋의 카드 아이콘은 색이 채워진 그림이라, 와이어프레임의 선 아이콘과 같은 시스템 심볼을 쓴다.
      Image(systemName: "creditcard")
        .font(.system(size: 12, weight: .regular))
        .foregroundStyle(Asset.Colors.neutralSubtler.color)
        .frame(width: 16, height: 18)

      VStack(alignment: .leading, spacing: 4) {
        if let refundText {
          line(refundText)
        }
        if let reasonText {
          line(reasonText)
        }
      }
      .frame(maxWidth: .infinity, alignment: .leading)
    }
    .padding(.horizontal, 16)
    .padding(.vertical, 12)
    .background(Asset.Colors.neutralLight.color)
    .clipShape(RoundedRectangle(cornerRadius: 8))
  }

  // MARK: - private method

  private func line(_ text: String) -> some View {
    Text(text)
      .fonts(.bodyMiniRegular)
      .foregroundStyle(Asset.Colors.neutralSubtler.color)
      .fixedSize(horizontal: false, vertical: true)
  }
}

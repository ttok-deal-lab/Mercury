//
//  SignOutNoticeRowView.swift
//  Setting
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 탈퇴 안내 한 줄. 안내 목록 점은 글자 대신 지름 4 원을 쓴다 (v10 문구 규칙).
struct SignOutNoticeRowView: View {
  let text: String
  var color: Color = Asset.Colors.neutralSubtler.color

  var body: some View {
    HStack(alignment: .firstTextBaseline, spacing: 8) {
      Circle()
        .fill(color)
        .frame(width: 4, height: 4)
        // 첫 줄 글자 가운데에 맞춘다.
        .alignmentGuide(.firstTextBaseline) { dimension in dimension[VerticalAlignment.center] + 5 }
      Text(text)
        .fonts(.bodyMiniRegular)
        .foregroundStyle(color)
        .fixedSize(horizontal: false, vertical: true)
    }
    .frame(maxWidth: .infinity, alignment: .leading)
  }
}

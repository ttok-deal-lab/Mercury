//
//  CrewBottomButtonBarView.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

import SwiftUI

import UIComponent

/// 화면 하단 버튼 영역 (좌우 20, 아래 20, 버튼 56). 버튼은 1개 또는 secondary + primary 2개를 넣는다.
struct CrewBottomButtonBarView<Content: View>: View {

  @ViewBuilder let content: () -> Content

  var body: some View {
    HStack(spacing: 8) {
      content()
    }
    .padding(.horizontal, 20)
    .padding(.bottom, 20)
    .background(Asset.Colors.neutralWhite.color)
  }
}

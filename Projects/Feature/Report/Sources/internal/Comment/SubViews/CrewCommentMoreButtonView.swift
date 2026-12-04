//
//  CrewCommentMoreButtonView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 댓글 오른쪽 ⋯ 버튼. 메뉴가 열려 있으면 자기 위치를 알려 팝업이 그 아래에 뜨게 한다.
struct CrewCommentMoreButtonView: View {

  let isMenuOpen: Bool
  let action: () -> Void

  var body: some View {
    Button(action: action) {
      Asset.Images.menuH.image
        .renderingMode(.template)
        .resizable()
        .scaledToFit()
        .frame(width: 18, height: 18)
        .foregroundStyle(Asset.Colors.neutralSubtle.color)
        .frame(width: 32, height: 32)
        .contentShape(Rectangle())
    }
    .anchorPreference(key: CrewCommentMenuAnchorKey.self, value: .bounds) { anchor in
      isMenuOpen ? anchor : nil
    }
  }
}

//
//  CrewCommentMenuAnchorKey.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

/// 메뉴가 열린 댓글의 ⋯ 버튼 위치. 화면 위 메뉴 팝업이 이 자리에 맞춰 뜬다.
struct CrewCommentMenuAnchorKey: PreferenceKey {
  static let defaultValue: Anchor<CGRect>? = nil

  static func reduce(value: inout Anchor<CGRect>?, nextValue: () -> Anchor<CGRect>?) {
    value = value ?? nextValue()
  }
}

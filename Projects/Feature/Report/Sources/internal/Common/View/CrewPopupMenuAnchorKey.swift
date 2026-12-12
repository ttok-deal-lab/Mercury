//
//  CrewPopupMenuAnchorKey.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

/// 메뉴를 연 ⋮ 버튼의 위치. 메뉴는 화면 맨 위에 그려야 다음 카드에 가리지 않아 위치만 올려 보낸다.
struct CrewPopupMenuAnchorKey: PreferenceKey {
  static let defaultValue: Anchor<CGRect>? = nil

  static func reduce(value: inout Anchor<CGRect>?, nextValue: () -> Anchor<CGRect>?) {
    value = value ?? nextValue()
  }
}

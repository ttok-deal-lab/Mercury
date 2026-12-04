//
//  CrewButtonStyleType.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

import SwiftUI

import UIComponent

/// 버튼 위계: 하단 1개 = primary, 2개 = secondary + primary
enum CrewButtonStyleType {
  case primary
  case secondary
  /// 테두리만 있는 보조 버튼 (주소 복사 등)
  case outline

  var textColor: Color {
    switch self {
    case .primary: Asset.Colors.neutralWhite.color
    case .secondary, .outline: Asset.Colors.neutral.color
    }
  }

  var backgroundColor: Color {
    switch self {
    case .primary: Asset.Colors.primary.color
    case .secondary: Asset.Colors.neutralWeak.color
    case .outline: Asset.Colors.neutralWhite.color
    }
  }

  var borderColor: Color? {
    switch self {
    case .primary, .secondary: nil
    case .outline: Asset.Colors.neutralMuted.color
    }
  }
}

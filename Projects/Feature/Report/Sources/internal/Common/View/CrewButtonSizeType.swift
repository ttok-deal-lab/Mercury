//
//  CrewButtonSizeType.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

import SwiftUI

import UIComponent

/// 버튼 높이 규격: 56 r12, 48 r12, 44 r10, 36 r8, 32 r8
enum CrewButtonSizeType {
  /// 하단 버튼, 팝업
  case large
  case medium
  case regular
  /// 카드 안 버튼
  case small
  case mini

  var height: CGFloat {
    switch self {
    case .large: 56
    case .medium: 48
    case .regular: 44
    case .small: 36
    case .mini: 32
    }
  }

  var cornerRadius: CGFloat {
    switch self {
    case .large, .medium: 12
    case .regular: 10
    case .small, .mini: 8
    }
  }

  var font: MercuryFont {
    switch self {
    case .large, .medium: .bodyLargeBold
    case .regular: .bodySmallMedium
    // 피그마의 카드·배너 안 작은 버튼은 15 Regular (D3, D4)
    case .small: .bodySmallRegular
    case .mini: .bodyMiniMedium
    }
  }
}

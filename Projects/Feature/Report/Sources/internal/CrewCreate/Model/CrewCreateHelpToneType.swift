//
//  CrewCreateHelpToneType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import UIComponent

/// 입력 칸 아래 도움말 색. 자동 입력 안내는 파랑, 검증 오류는 빨강
enum CrewCreateHelpToneType {
  case normal
  case primary
  case critical

  var color: Color {
    switch self {
    case .normal: Asset.Colors.neutralSubtler.color
    case .primary: Asset.Colors.primary.color
    case .critical: Asset.Colors.critical.color
    }
  }
}

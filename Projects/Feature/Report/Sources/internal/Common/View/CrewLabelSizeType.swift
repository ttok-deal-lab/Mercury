//
//  CrewLabelSizeType.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

import SwiftUI

import UIComponent

/// 라벨 크기: 카드는 20 (11/14 M), 상세와 관리의 큰 라벨은 24 (13/18 M)
enum CrewLabelSizeType {
  case small
  case large

  var font: MercuryFont {
    switch self {
    case .small: .captionLargeMedium
    case .large: .bodyMicroMedium
    }
  }

  var cornerRadius: CGFloat {
    switch self {
    case .small: 4
    case .large: 6
    }
  }
}

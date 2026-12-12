//
//  CrewLabelToneType.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

import SwiftUI

import UIComponent

/// 상태 라벨 색 (v10 상태 규칙)
enum CrewLabelToneType {
  /// 진행 중, 참여 가능 (모집중, 참가 확정, 성사)
  case primary
  /// 대기, 종료, 정보 (모집예정, 모집 마감, 임장 완료, 카운트다운)
  case neutral
  /// 조치 필요, 실패 (결제 대기, 미성사, 크루 취소)
  case critical

  var textColor: Color {
    switch self {
    case .primary: Asset.Colors.primary.color
    case .neutral: Asset.Colors.neutralSubtler.color
    case .critical: Asset.Colors.critical.color
    }
  }

  var backgroundColor: Color {
    switch self {
    case .primary: Asset.Colors.primaryLight.color
    case .neutral: Asset.Colors.neutralWeak.color
    case .critical: Asset.Colors.criticalWeak.color
    }
  }
}

//
//  MyCrewTabType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import UIComponent

/// 내 크루 탭. 탭에는 개수를 붙이지 않는다 (개수는 위 타일).
enum MyCrewTabType: String, CaseIterable, Identifiable, Hashable {
  case joined
  /// 올린 보고서 (C2-5)
  case myReport
  /// 크루장 보고서 (C2-6)
  case leaderReport

  var id: String { rawValue }

  var title: String {
    switch self {
    case .joined: L10n.crewMycrewTabJoined
    case .myReport: L10n.crewMycrewMyReport
    case .leaderReport: L10n.crewMycrewLeaderReport
    }
  }
}

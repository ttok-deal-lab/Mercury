//
//  CrewReportVisibilityType+Title.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain
import UIComponent

extension CrewReportVisibilityType {
  /// 공개 범위 라벨과 고르기 버튼 글자
  var title: String {
    switch self {
    case .public: L10n.crewReportVisibilityPublic
    case .crewOnly: L10n.crewReportVisibilityCrew
    }
  }
}

//
//  CrewReportVisibilityType+ViewerTitle.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain
import UIComponent

extension CrewReportVisibilityType {
  /// 보고서 뷰어와 올린 보고서 카드의 공개 범위 라벨
  var viewerTitle: String {
    switch self {
    case .public: L10n.crewReportViewerVisibilityPublic
    case .crewOnly: L10n.crewReportViewerVisibilityCrewOnly
    }
  }
}

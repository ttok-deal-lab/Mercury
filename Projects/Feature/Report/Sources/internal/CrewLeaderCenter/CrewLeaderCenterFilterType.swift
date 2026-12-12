//
//  CrewLeaderCenterFilterType.swift
//  Report
//
//  Created by 최수훈 on 11/2/26.
//

import Foundation

import Domain
import UIComponent

/// 내가 만든 크루 칩 (서버 탭과 1:1)
enum CrewLeaderCenterFilterType: CaseIterable {
  case draft
  case recruiting
  case done
  case cancelled

  var title: String {
    switch self {
    case .draft: L10n.reportLeaderCenterFilterDraft
    case .recruiting: L10n.reportCrewStatusRecruiting
    case .done: L10n.reportLeaderCenterFilterDone
    case .cancelled: L10n.reportLeaderCenterFilterCancelled
    }
  }

  var tab: CrewLeaderScheduleTabType {
    switch self {
    case .draft: .draft
    case .recruiting: .recruiting
    case .done: .done
    case .cancelled: .cancelled
    }
  }
}

//
//  CrewLeaderCenterFilterType.swift
//  Report
//
//  Created by 최수훈 on 11/2/26.
//

import Foundation

import Domain
import UIComponent

/// 크루장 센터 내 크루 칩. 미성사는 취소 쪽으로 묶는다 (내 크루 취소/환불과 같은 기준).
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

  func contains(_ status: CrewScheduleStatusType?) -> Bool {
    switch self {
    case .draft: status == .draft
    case .recruiting: status == .recruiting
    case .done: status == .closed || status == .completed
    case .cancelled: status == .cancelled || status == .failed
    }
  }
}

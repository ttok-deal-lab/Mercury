//
//  ReportCrewSortType.swift
//  Report
//
//  Created by 최수훈 on 10/25/26.
//

import Foundation

import Domain
import UIComponent

enum ReportCrewSortType: CaseIterable {
  case deadlineAsc
  case deadlineDesc
  case feeAsc
  case feeDesc
  case remainingDesc
  case remainingAsc

  var title: String {
    switch self {
    case .deadlineAsc: L10n.reportCrewListSortDeadlineAsc
    case .deadlineDesc: L10n.reportCrewListSortDeadlineDesc
    case .feeAsc: L10n.reportCrewListSortFeeAsc
    case .feeDesc: L10n.reportCrewListSortFeeDesc
    case .remainingDesc: L10n.reportCrewListSortRemainingDesc
    case .remainingAsc: L10n.reportCrewListSortRemainingAsc
    }
  }

  var serverOrder: CrewScheduleOrderType {
    switch self {
    case .deadlineAsc: .recruitEndAsc
    case .deadlineDesc: .recruitEndDesc
    case .feeAsc: .priceAsc
    case .feeDesc: .priceDesc
    case .remainingDesc: .remainingDesc
    case .remainingAsc: .remainingAsc
    }
  }
}

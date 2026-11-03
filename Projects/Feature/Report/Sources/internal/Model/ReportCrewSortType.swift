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

  /// 서버 ScheduleOrder 에 마감순이 없어, 추가되기 전까지 마감순은 최근 등록순으로 요청한다.
  /// 남은 자리순은 서버의 확정 인원순(PARTICIPANTS_*) 을 반대로 쓴다.
  var serverOrder: CrewScheduleOrderType {
    switch self {
    case .deadlineAsc, .deadlineDesc: .recent
    case .feeAsc: .priceAsc
    case .feeDesc: .priceDesc
    case .remainingDesc: .participantsAsc
    case .remainingAsc: .participantsDesc
    }
  }
}

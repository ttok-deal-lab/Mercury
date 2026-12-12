//
//  CrewDetailBottomActionType+Display.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

import UIComponent

extension CrewDetailBottomActionType {
  var primaryTitle: String? {
    switch self {
    case .none: nil
    case .openAlarm: L10n.crewActionOpenAlarm
    case .openAlarmOn: L10n.crewActionOpenAlarmCancel
    case .apply: L10n.crewActionApply
    case .seatFull: L10n.crewActionSeatFull
    case .payOrCancelApply: L10n.crewActionPay
    case .cancelJoin: L10n.crewActionCancelJoin
    case .recruitClosed: L10n.crewActionRecruitClosed
    case .submitReport: L10n.crewActionSubmitReport
    case .writeReview: L10n.crewActionWriteReview
    case .editReview: L10n.crewActionEditReview
    case .blocked: L10n.crewActionBlocked
    }
  }

  var secondaryTitle: String? {
    self == .payOrCancelApply ? L10n.crewActionCancelApply : nil
  }

  /// 참가 취소, 오픈 알림 취소는 되돌리는 동작이라 secondary 로 둔다.
  var primaryStyle: CrewButtonStyleType {
    self == .cancelJoin || self == .openAlarmOn ? .secondary : .primary
  }

  var isEnabled: Bool {
    switch self {
    case .seatFull, .recruitClosed, .blocked: false
    case .none, .openAlarm, .openAlarmOn, .apply, .payOrCancelApply, .cancelJoin, .submitReport, .writeReview, .editReview: true
    }
  }
}

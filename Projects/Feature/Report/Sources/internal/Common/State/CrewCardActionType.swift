//
//  CrewCardActionType.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

import UIComponent

/// 내 크루 카드 안 버튼 (36). 주 동작은 primary, 나머지는 secondary
enum CrewCardActionType: Equatable, CaseIterable {
  case cancelApply
  case pay
  case cancelJoin
  case viewPlace
  case writeReview
  case editReview
  case submitReport
  case viewReport
  case leaderReport

  var title: String {
    switch self {
    case .cancelApply: L10n.crewActionCancelApply
    case .pay: L10n.crewActionPay
    case .cancelJoin: L10n.crewActionCancelJoin
    case .viewPlace: L10n.crewActionViewPlace
    case .writeReview: L10n.crewActionWriteReview
    case .editReview: L10n.crewActionEditReview
    case .submitReport: L10n.crewActionSubmitReport
    case .viewReport: L10n.crewActionViewReport
    case .leaderReport: L10n.crewActionLeaderReport
    }
  }

  var isPrimary: Bool {
    switch self {
    case .pay, .submitReport: true
    case .cancelApply, .cancelJoin, .viewPlace, .writeReview, .editReview, .viewReport, .leaderReport: false
    }
  }
}

extension CrewCardActionType {
  /// 상태 표의 '내 크루 카드 버튼'. 완료 카드는 리뷰, 보고서 여부에 따라 내 크루 화면이 다시 고른다.
  static func actions(for status: CrewMemberDisplayStatusType) -> [CrewCardActionType] {
    switch status {
    case .pendingPayment: [.cancelApply, .pay]
    case .confirmed: [.cancelJoin]
    case .success: [.viewPlace]
    case .completed: [.writeReview, .submitReport]
    case .upcoming, .recruiting, .seatFull, .recruitClosed, .failed, .cancelled, .cancelledByMe, .paymentExpired: []
    }
  }
}

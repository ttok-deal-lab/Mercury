//
//  CrewMemberDisplayStatusType.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

import UIComponent

/// 크루원, 일반 사용자에게 보이는 표시 상태 (v10 상태 표 12행).
/// 크루 상태와 내 신청 상태를 합쳐 정하고, 라벨과 버튼은 모든 화면에서 이 값을 따른다.
enum CrewMemberDisplayStatusType: CaseIterable {
  case upcoming
  case recruiting
  /// 남은 자리 0. 라벨은 모집중 그대로다.
  case seatFull
  case pendingPayment
  /// 참가 확정이고 아직 모집 중
  case confirmed
  /// 모집이 끝난 크루를 참가하지 않은 사람이 볼 때
  case recruitClosed
  /// 참가 확정이고 크루가 성사됨
  case success
  case completed
  case failed
  case cancelled
  case cancelledByMe
  case paymentExpired

  var title: String {
    switch self {
    case .upcoming: L10n.reportCrewListUpcoming
    case .recruiting, .seatFull: L10n.reportCrewStatusRecruiting
    case .pendingPayment: L10n.crewStatusPendingPayment
    case .confirmed: L10n.crewStatusConfirmed
    case .recruitClosed: L10n.crewStatusRecruitClosed
    case .success: L10n.reportCrewStatusSuccess
    case .completed: L10n.reportCrewStatusCompleted
    case .failed: L10n.reportCrewStatusFailed
    case .cancelled: L10n.reportCrewStatusCancelled
    case .cancelledByMe: L10n.crewStatusCancelledByMe
    case .paymentExpired: L10n.crewStatusPaymentExpired
    }
  }

  var tone: CrewLabelToneType {
    switch self {
    case .recruiting, .seatFull, .confirmed, .success: .primary
    case .upcoming, .recruitClosed, .completed, .cancelledByMe, .paymentExpired: .neutral
    case .pendingPayment, .failed, .cancelled: .critical
    }
  }
}

//
//  CrewMatch+CrewManage.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

extension CrewMatch {
  /// 돌려받은 금액 + 포인트
  var refundTotal: Int {
    (refund?.amount ?? 0) + (refund?.returnPoint ?? 0)
  }

  /// 크루 취소나 미성사로 참가비를 돌려받은 참가 (E6-8 크루원 목록).
  /// 결제하지 않은 신청이 함께 취소된 건과 크루원이 스스로 취소한 건은 빠진다.
  var isCrewCancelRefund: Bool {
    let isCancelledWithCrew: Bool
    switch status {
    case .cancelledByLeader:
      isCancelledWithCrew = true
    case .cancelledBySystem:
      switch cancelReasonCode {
      case .recruitFailed, .scheduleCancelled, .operatorCancelled, .none: isCancelledWithCrew = true
      case .user, .paymentExpired, .userSuspended: isCancelledWithCrew = false
      }
    case .pendingPayment, .confirmed, .completed, .cancelledByUser, .none:
      isCancelledWithCrew = false
    }
    return isCancelledWithCrew && (paidAt != nil || refundTotal > 0)
  }
}

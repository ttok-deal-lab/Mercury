//
//  CrewMatchStatusType.swift
//  Domain
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

public enum CrewMatchStatusType: String, Sendable, CaseIterable {
  case pendingPayment = "PENDING_PAYMENT"
  case confirmed = "CONFIRMED"
  case cancelledByUser = "CANCELLED_BY_USER"
  case cancelledByLeader = "CANCELLED_BY_LEADER"
  case cancelledBySystem = "CANCELLED_BY_SYSTEM"
  case completed = "COMPLETED"
  
  /// 취소되지 않은 참가 (내 크루 · 참여중 표시 대상)
  public var isParticipating: Bool {
    switch self {
    case .pendingPayment, .confirmed, .completed: return true
    case .cancelledByUser, .cancelledByLeader, .cancelledBySystem: return false
    }
  }
}

//
//  CrewLeaderMatchFilterType.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루원 목록 필터
public enum CrewLeaderMatchFilterType: String, Sendable, CaseIterable {
  /// 참가 확정 (임장 완료 포함)
  case confirmed = "CONFIRMED"
  case pendingPayment = "PENDING_PAYMENT"
  case cancelled = "CANCELLED"
}

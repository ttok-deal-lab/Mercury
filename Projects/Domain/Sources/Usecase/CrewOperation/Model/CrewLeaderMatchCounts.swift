//
//  CrewLeaderMatchCounts.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 상태별 사람 수 (신청 인원의 합)
public struct CrewLeaderMatchCounts: Sendable, Equatable {
  public let total: Int
  /// 참가 확정 (임장 완료 포함)
  public let confirmed: Int
  public let pendingPayment: Int
  public let cancelled: Int

  public init(total: Int, confirmed: Int, pendingPayment: Int, cancelled: Int) {
    self.total = total
    self.confirmed = confirmed
    self.pendingPayment = pendingPayment
    self.cancelled = cancelled
  }
}

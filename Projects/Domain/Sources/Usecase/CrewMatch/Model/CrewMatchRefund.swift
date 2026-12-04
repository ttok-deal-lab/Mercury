//
//  CrewMatchRefund.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 환불 내역. 돌려받은 것이 없으면 금액과 포인트가 0 이고 refundedAt 이 nil 이다.
public struct CrewMatchRefund: Sendable, Equatable {
  /// 결제수단으로 돌려받은 금액(원)
  public let amount: Int
  /// 돌려받은 포인트
  public let returnPoint: Int
  /// 환불 비율(%) = (금액 + 포인트) ÷ 참가비
  public let rate: Int
  public let refundedAt: Date?

  public init(amount: Int, returnPoint: Int, rate: Int, refundedAt: Date?) {
    self.amount = amount
    self.returnPoint = returnPoint
    self.rate = rate
    self.refundedAt = refundedAt
  }
}

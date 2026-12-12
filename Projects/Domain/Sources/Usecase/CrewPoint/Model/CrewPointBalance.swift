//
//  CrewPointBalance.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 보유 포인트
public struct CrewPointBalance: Sendable, Equatable {
  /// 지금 쓸 수 있는 포인트
  public let balance: Int
  /// 30일 안에 소멸할 포인트 합계. 없으면 0
  public let expiringSoonAmount: Int
  /// 그중 가장 빠른 소멸 시각
  public let expiringSoonAt: Date?

  public init(balance: Int, expiringSoonAmount: Int, expiringSoonAt: Date?) {
    self.balance = balance
    self.expiringSoonAmount = expiringSoonAmount
    self.expiringSoonAt = expiringSoonAt
  }
}

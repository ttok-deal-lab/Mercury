//
//  CrewUserBlock.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 내가 차단한 사용자
public struct CrewUserBlock: Sendable, Identifiable, Equatable {
  public let targetUserId: Int
  /// 탈퇴 등으로 없으면 nil
  public let nickname: String?
  public let blockedAt: Date?

  public var id: Int { targetUserId }

  public init(targetUserId: Int, nickname: String?, blockedAt: Date?) {
    self.targetUserId = targetUserId
    self.nickname = nickname
    self.blockedAt = blockedAt
  }
}

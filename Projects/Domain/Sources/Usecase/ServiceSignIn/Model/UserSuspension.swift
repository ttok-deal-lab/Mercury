//
//  UserSuspension.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 정지된 계정의 안내 (로그인 응답의 statusReason, suspension)
public struct UserSuspension: Sendable, Equatable {
  /// 정지 사유. 없으면 화면이 기본 문구를 쓴다.
  public let reason: String?
  public let suspendedAt: Date?
  /// 정지로 취소된 내 크루 수 (크루장)
  public let cancelledScheduleCount: Int
  /// 정지로 취소된 내 참가 수 (크루원)
  public let cancelledMatchCount: Int

  public init(reason: String?, suspendedAt: Date?, cancelledScheduleCount: Int, cancelledMatchCount: Int) {
    self.reason = reason
    self.suspendedAt = suspendedAt
    self.cancelledScheduleCount = cancelledScheduleCount
    self.cancelledMatchCount = cancelledMatchCount
  }
}

//
//  CrewMatchCancelReasonCodeType.swift
//  Domain
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

/// 참가가 취소된 구분
public enum CrewMatchCancelReasonCodeType: String, Sendable, CaseIterable {
  /// 내가 취소 (결제 대기였으면 신청 취소)
  case user = "USER"
  case paymentExpired = "PAYMENT_EXPIRED"
  /// 미성사
  case recruitFailed = "RECRUIT_FAILED"
  /// 크루장이 크루 취소
  case scheduleCancelled = "SCHEDULE_CANCELLED"
  /// 운영 사정으로 크루 취소
  case operatorCancelled = "OPERATOR_CANCELLED"
  /// 정지로 참가 취소
  case userSuspended = "USER_SUSPENDED"
}

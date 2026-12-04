//
//  CrewRefundPreview.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 참가 취소 미리보기. 금액은 원, 포인트는 P. 참가비 = paidAmount + usedPoint
public struct CrewRefundPreview: Sendable, Equatable {
  /// 지금 취소할 수 있는지. 결제 대기는 언제든, 참가 확정은 모집 마감 전까지
  public let isCancellable: Bool
  /// 환불 비율(%)
  public let refundRate: Int
  /// 결제수단으로 돌려받는 금액
  public let refundAmount: Int
  /// 취소 수수료
  public let feeAmount: Int
  /// 결제수단으로 낸 금액. 결제 대기와 무료 크루는 0
  public let paidAmount: Int
  /// 포인트로 낸 금액
  public let usedPoint: Int
  /// 돌려받는 포인트
  public let returnPoint: Int
  /// 환불 기준 구간
  public let policy: [CrewRefundTier]

  public init(
    isCancellable: Bool,
    refundRate: Int,
    refundAmount: Int,
    feeAmount: Int,
    paidAmount: Int,
    usedPoint: Int,
    returnPoint: Int,
    policy: [CrewRefundTier]
  ) {
    self.isCancellable = isCancellable
    self.refundRate = refundRate
    self.refundAmount = refundAmount
    self.feeAmount = feeAmount
    self.paidAmount = paidAmount
    self.usedPoint = usedPoint
    self.returnPoint = returnPoint
    self.policy = policy
  }
}

//
//  SampleCrewCancelFixture.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 참가 취소(C4-1)와 취소 확인, 예외(C4-2)의 샘플
enum SampleCrewCancelFixture {
  /// 모집이 마감돼 취소할 수 없는 참가
  static let notCancellableMatchID = 9541
  /// 포인트로만 낸 참가 (돌려받는 것은 포인트)
  static let pointOnlyMatchID = 9542
  /// 미리보기는 취소할 수 있었지만 취소하는 사이 마감된 참가
  static let closedWhileCancellingMatchID = 9543

  /// 와이어프레임 C4-1: 29,000원 + 1,000P, 임장 6~3일 전 50%
  static func refundPreview(matchID: Int) -> CrewRefundPreview {
    switch matchID {
    case notCancellableMatchID:
      return CrewRefundPreview(
        isCancellable: false,
        refundRate: 0,
        refundAmount: 0,
        feeAmount: 0,
        paidAmount: 29_000,
        usedPoint: 1_000,
        returnPoint: 0,
        policy: []
      )
    case pointOnlyMatchID:
      return CrewRefundPreview(
        isCancellable: true,
        refundRate: 100,
        refundAmount: 0,
        feeAmount: 0,
        paidAmount: 0,
        usedPoint: 15_000,
        returnPoint: 15_000,
        policy: policy(appliedRate: 100)
      )
    default:
      return CrewRefundPreview(
        isCancellable: true,
        refundRate: 50,
        refundAmount: 15_000,
        feeAmount: 15_000,
        paidAmount: 29_000,
        usedPoint: 1_000,
        returnPoint: 0,
        policy: policy(appliedRate: 50)
      )
    }
  }

  private static func policy(appliedRate: Int) -> [CrewRefundTier] {
    [
      CrewRefundTier(label: "임장 7일 전까지", rate: 100, minDaysBefore: 7, maxDaysBefore: nil, isApplied: appliedRate == 100),
      CrewRefundTier(label: "임장 6~3일 전", rate: 50, minDaysBefore: 3, maxDaysBefore: 6, isApplied: appliedRate == 50),
      CrewRefundTier(label: "임장 2일 전부터", rate: 0, minDaysBefore: nil, maxDaysBefore: 2, isApplied: appliedRate == 0)
    ]
  }
}

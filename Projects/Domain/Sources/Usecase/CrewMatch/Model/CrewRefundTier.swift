//
//  CrewRefundTier.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 환불 기준 구간 (임장일까지 남은 날 기준)
public struct CrewRefundTier: Sendable, Equatable {
  /// 표기. 예) 임장일 7일 전까지
  public let label: String
  /// 환불 비율(%)
  public let rate: Int
  public let minDaysBefore: Int?
  public let maxDaysBefore: Int?
  /// 지금 해당하는 구간
  public let isApplied: Bool

  public init(label: String, rate: Int, minDaysBefore: Int?, maxDaysBefore: Int?, isApplied: Bool) {
    self.label = label
    self.rate = rate
    self.minDaysBefore = minDaysBefore
    self.maxDaysBefore = maxDaysBefore
    self.isApplied = isApplied
  }
}

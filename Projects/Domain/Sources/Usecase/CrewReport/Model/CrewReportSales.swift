//
//  CrewReportSales.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루장 보고서 판매 현황 (올린 크루장에게만 온다). 결제 완료된 구매만 센다.
public struct CrewReportSales: Sendable, Equatable {
  /// 판매 금액 (포인트로 낸 금액 포함)
  public let salesAmount: Int
  /// 크루원 할인가로 팔린 건수
  public let memberPriceCount: Int
  /// 정가로 팔린 건수
  public let listPriceCount: Int
  /// 정산 예정 금액 (판매 금액의 90%)
  public let expectedPayout: Int

  public init(salesAmount: Int, memberPriceCount: Int, listPriceCount: Int, expectedPayout: Int) {
    self.salesAmount = salesAmount
    self.memberPriceCount = memberPriceCount
    self.listPriceCount = listPriceCount
    self.expectedPayout = expectedPayout
  }
}

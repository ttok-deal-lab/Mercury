//
//  SampleCrewSettlementUsecase.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 샘플앱용 CrewSettlementUsecasable. 화면을 만드는 story 에서 필요한 응답을 채운다.
final class SampleCrewSettlementUsecase: CrewSettlementUsecasable, @unchecked Sendable {
  static let shared = SampleCrewSettlementUsecase()

  /// 와이어프레임 D8 의 금액. 연, 월을 안 주면 다음 달(지급 예정 달)
  func fetchSettlement(year: Int?, month: Int?) async throws -> CrewLeaderSettlement {
    let calendar = Calendar(identifier: .gregorian)
    let next = calendar.date(byAdding: .month, value: 1, to: Date()) ?? Date()
    let target = (year: year ?? calendar.component(.year, from: next), month: month ?? calendar.component(.month, from: next))
    let yearMonth = String(format: "%04d-%02d", target.year, target.month)
    let isLatest = year == nil || (target.year == calendar.component(.year, from: next) && target.month == calendar.component(.month, from: next))
    let items: [CrewLeaderSettlementItem] = isLatest ? [
      CrewLeaderSettlementItem(productType: .participation, crewScheduleId: 102, reportId: nil, title: "봉천동 아파트 3곳 같이 임장해요", orderCount: 5, paidAmount: 150_000, refundedAmount: 0, feeAmount: 15_000, payoutAmount: 135_000),
      CrewLeaderSettlementItem(productType: .participation, crewScheduleId: 301, reportId: nil, title: "봉천역 소형 아파트 퇴근길 임장", orderCount: 6, paidAmount: 60_000, refundedAmount: 0, feeAmount: 6_000, payoutAmount: 54_000),
      CrewLeaderSettlementItem(productType: .reportPurchase, crewScheduleId: 102, reportId: 1, title: "실거래가 3년 비교와 적정 입찰가", orderCount: 12, paidAmount: 148_800, refundedAmount: 0, feeAmount: 14_880, payoutAmount: 133_920)
    ] : []
    let payoutFrom = calendar.date(from: DateComponents(year: target.year, month: target.month, day: 10))
    let payoutTo = calendar.date(from: DateComponents(year: target.year, month: target.month, day: 15))
    return CrewLeaderSettlement(
      yearMonth: yearMonth,
      salesYearMonth: nil,
      payoutDateFrom: payoutFrom,
      payoutDateTo: payoutTo,
      expectedPayoutAmount: items.map(\.payoutAmount).reduce(0, +),
      participationPayoutAmount: items.filter { $0.productType == .participation }.map(\.payoutAmount).reduce(0, +),
      reportSalesPayoutAmount: items.filter { $0.productType == .reportPurchase }.map(\.payoutAmount).reduce(0, +),
      paidAmount: items.map(\.paidAmount).reduce(0, +),
      refundedAmount: 0,
      feeAmount: items.map(\.feeAmount).reduce(0, +),
      items: items
    )
  }
}

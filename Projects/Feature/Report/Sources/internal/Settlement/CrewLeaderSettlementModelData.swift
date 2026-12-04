//
//  CrewLeaderSettlementModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

/// 크루장 월 정산 (D8)
// 비동기 메서드가 메인 스레드 밖에서 상태를 바꾸면 화면 갱신이 빠질 수 있어 메인 액터에 묶는다.
@MainActor
@Observable
final class CrewLeaderSettlementModelData {
  var settlement: CrewLeaderSettlement?
  var year: Int?
  var month: Int?
  var isLoading = false
  var error: Error?

  /// 처음 연 달(서버가 정한 지급 예정 달). 그보다 뒤 달은 아직 정산할 것이 없다.
  @ObservationIgnored private var latestYearMonth: (year: Int, month: Int)?
  private let settlementUsecase: CrewSettlementUsecasable

  init(settlementUsecase: CrewSettlementUsecasable) {
    self.settlementUsecase = settlementUsecase
  }

  var monthTitle: String {
    guard let year, let month else { return "" }
    return L10n.crewSettlementMonth(year, month)
  }

  var canGoNext: Bool {
    guard let year, let month, let latest = latestYearMonth else { return false }
    return (year, month) < (latest.year, latest.month)
  }

  func onAppear() async {
    guard settlement == nil else { return }
    await load(year: nil, month: nil)
  }

  func move(by offset: Int) async {
    guard let year, let month else { return }
    var newMonth = month + offset
    var newYear = year
    if newMonth < 1 { newMonth = 12; newYear -= 1 }
    if newMonth > 12 { newMonth = 1; newYear += 1 }
    await load(year: newYear, month: newMonth)
  }

  // MARK: - private method

  private func load(year: Int?, month: Int?) async {
    isLoading = true
    defer { isLoading = false }
    do {
      let result = try await settlementUsecase.fetchSettlement(year: year, month: month)
      settlement = result
      // 서버 yearMonth(yyyy-MM)로 지금 보고 있는 달을 정한다.
      let parts = result.yearMonth.split(separator: "-").compactMap { Int($0) }
      if parts.count == 2 {
        self.year = parts[0]
        self.month = parts[1]
        if latestYearMonth == nil {
          latestYearMonth = (parts[0], parts[1])
        }
      }
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }
}

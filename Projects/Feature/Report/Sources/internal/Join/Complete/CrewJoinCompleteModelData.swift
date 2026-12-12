//
//  CrewJoinCompleteModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain

// 비동기 응답이 화면 상태를 메인 밖에서 동시에 바꾸지 않게 메인 액터에서 갱신한다.
@Observable
@MainActor
final class CrewJoinCompleteModelData {
  // MARK: - internal property
  let scheduleID: Int
  var schedule: CrewSchedule?
  /// 참가비 주문. 무료 크루는 주문이 없다.
  var order: CrewOrder?
  var isLoading = false
  var error: Error?

  /// 결제수단으로 낸 금액. 무료 크루는 0 (표기는 '무료')
  var paidAmount: Int {
    order?.cashAmount ?? 0
  }

  /// 무료 크루(주문 없음)는 '무료', 포인트로 전액 낸 주문은 0원 (B5-1)
  var paidAmountText: String {
    order == nil ? CrewFormat.fee(0) : CrewFormat.won(paidAmount)
  }

  var usedPoint: Int {
    order?.pointAmount ?? 0
  }

  /// 포인트로 전액 낸 주문과 무료 크루는 결제수단 행이 없다.
  var paymentMethodLabel: String? {
    guard paidAmount > 0, let method = order?.paymentMethod else { return nil }
    return method.label ?? method.cardCompany ?? method.easyPayProvider
  }

  var shareURL: URL? {
    CrewShareLink.url(scheduleID: scheduleID)
  }

  // MARK: - private property
  private let orderID: Int?
  private let crewScheduleUsecase: CrewScheduleUsecasable
  private let crewOrderUsecase: CrewOrderUsecasable

  // MARK: - life cycle
  init(
    scheduleID: Int,
    orderID: Int?,
    crewScheduleUsecase: CrewScheduleUsecasable,
    crewOrderUsecase: CrewOrderUsecasable
  ) {
    self.scheduleID = scheduleID
    self.orderID = orderID
    self.crewScheduleUsecase = crewScheduleUsecase
    self.crewOrderUsecase = crewOrderUsecase
  }

  // MARK: - internal method

  /// 확정 뒤 인원(크루원 n/정원)과 결제 정보를 다시 받는다.
  func onAppear() async {
    guard schedule == nil else { return }
    isLoading = true
    defer { isLoading = false }
    do {
      async let scheduleTask = crewScheduleUsecase.fetchSchedule(id: scheduleID)
      if let orderID {
        order = try await crewOrderUsecase.fetchOrder(id: orderID)
      }
      schedule = try await scheduleTask
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }
}

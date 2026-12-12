//
//  CrewPaymentModelData.swift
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
final class CrewPaymentModelData {
  // MARK: - internal property
  var summary: CrewPaymentSummary?
  /// 보유 포인트
  var balance = 0
  /// 포인트 입력 칸의 글자 (천 단위 쉼표 포함)
  var pointText = ""
  var agreements: Set<CrewPaymentAgreementType> = []
  var isLoading = false
  /// 결제 준비부터 승인까지 진행 중. 버튼을 막아 두 번 결제되지 않게 한다.
  var isPaying = false
  var error: Error?
  /// 화면이 팝업이나 이동으로 처리한 뒤 nil 로 돌린다.
  var event: CrewPaymentEventType?
  /// 들어올 때 이미 결제할 수 없는 상태가 아닌 오류로 실패하면 화면을 닫는다.
  var closesOnError = false

  /// 쓸 수 있는 최대 포인트 = 보유와 결제 금액 중 작은 값을 100P 단위로 내림
  var maxPoint: Int {
    Self.floorToUnit(min(balance, summary?.amount ?? 0))
  }

  /// 결제에 쓸 포인트. 입력 중이어도 100P 단위로 내린 값으로 금액을 바로 계산한다.
  var usePoint: Int {
    Self.floorToUnit(min(Self.number(from: pointText), maxPoint))
  }

  /// 결제수단으로 낼 금액
  var cashAmount: Int {
    max((summary?.amount ?? 0) - usePoint, 0)
  }

  /// 포인트로 전액 (B4-1): 결제창 없이 바로 확정된다.
  var isAllPoint: Bool {
    cashAmount == 0 && usePoint > 0
  }

  var isAllAgreed: Bool {
    agreements.count == CrewPaymentAgreementType.allCases.count
  }

  var canPay: Bool {
    summary?.state == .payable && isAllAgreed && !isPaying
  }

  // MARK: - private property
  private static let pointUnit = 100
  private let target: CrewPaymentTarget
  private let crewPointUsecase: CrewPointUsecasable
  @ObservationIgnored private var hasNotifiedExpiry = false

  // MARK: - life cycle
  init(target: CrewPaymentTarget, crewPointUsecase: CrewPointUsecasable) {
    self.target = target
    self.crewPointUsecase = crewPointUsecase
  }

  // MARK: - internal method

  func onAppear() async {
    guard summary == nil else { return }
    isLoading = true
    defer { isLoading = false }
    async let summaryTask = target.fetchSummary()
    async let balanceTask = crewPointUsecase.fetchBalance()
    do {
      let summary = try await summaryTask
      self.summary = summary
      // 포인트를 못 받아도 결제는 할 수 있어 0P 로 둔다.
      balance = (try? await balanceTask)?.balance ?? 0
      handleEntryState(summary.state)
    } catch {
      _ = try? await balanceTask
      closesOnError = true
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  /// 입력 중에는 숫자만 남긴다. 입력 칸은 편집 중에 바뀐 값을 다시 그리지 않아, 쉼표와 최대값 맞춤은 입력을 마칠 때 한다.
  func updatePointText(_ text: String) {
    pointText = String(text.filter(\.isNumber).prefix(9))
  }

  /// 입력을 마치면 100P 단위로 내린 값을 보여준다.
  func finishPointEditing() {
    pointText = usePoint > 0 ? CrewFormat.decimal(usePoint) : ""
  }

  func useAllPoint() {
    pointText = maxPoint > 0 ? CrewFormat.decimal(maxPoint) : ""
  }

  func toggleAllAgreements() {
    agreements = isAllAgreed ? [] : Set(CrewPaymentAgreementType.allCases)
  }

  func toggle(_ agreement: CrewPaymentAgreementType) {
    if agreements.contains(agreement) {
      agreements.remove(agreement)
    } else {
      agreements.insert(agreement)
    }
  }

  /// 결제 남은 시간이 0 이 되면 한 번만 만료를 알린다. 결제 중이면 서버 응답을 기다린다.
  func checkExpiry(now: Date = Date()) {
    guard !hasNotifiedExpiry, !isPaying, summary?.state == .payable,
          let expiresAt = summary?.expiresAt, now >= expiresAt else { return }
    hasNotifiedExpiry = true
    event = .expired
  }

  func reloadBalance() async {
    guard let balance = try? await crewPointUsecase.fetchBalance().balance else { return }
    self.balance = balance
    finishPointEditing()
  }

  /// 결제 준비 → 결제창 → 승인. 포인트로 전액이면 결제창 없이 승인한다.
  func pay() async {
    guard canPay else { return }
    isPaying = true
    defer { isPaying = false }
    let point = usePoint

    let preparation: CrewPaymentPreparation
    do {
      preparation = try await target.preparePayment(usePoint: point)
    } catch {
      await handle(error)
      return
    }

    var payToken: String?
    if preparation.cashAmount > 0 {
      switch await gateway(for: preparation).requestPayment(preparation) {
      case .approved(let token):
        payToken = token
      case .cancelled:
        return
      case .unsupported:
        event = .unsupported
        return
      }
    }

    do {
      // 결제 번호가 없는 포인트 전액 결제만 쓸 포인트를 승인 때 보낸다.
      let order = try await target.pay(
        paymentNo: preparation.paymentNo,
        payToken: payToken,
        usePoint: preparation.paymentNo == nil ? point : nil
      )
      event = .completed(orderID: order.id)
    } catch let serverError as CrewServerError {
      await handle(serverError)
    } catch {
      // 승인 응답을 받지 못함: 서버에서는 결제됐을 수 있어 확정 여부부터 확인한다.
      await resolveLostApproval(error)
    }
  }

  // MARK: - private method

  private func gateway(for preparation: CrewPaymentPreparation) -> PaymentGateway {
    preparation.isManualProvider ? ManualPaymentGateway() : UnsupportedPaymentGateway()
  }

  private func handleEntryState(_ state: CrewPaymentEntryStateType) {
    switch state {
    case .payable:
      break
    case .paid(let orderID):
      event = .completed(orderID: orderID)
    case .expired:
      event = .expired
    case .crewCancelled:
      event = .crewCancelled
    case .unavailable:
      closesOnError = true
      error = MercuryError(.unknown)
    }
  }

  private func handle(_ error: Error) async {
    guard let serverError = error as? CrewServerError else {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
      return
    }
    switch serverError.code {
    case .crewPaymentExpired:
      event = .expired
    case .crewScheduleCancelled:
      event = .crewCancelled
    case .crewPaymentFailed:
      event = .paymentFailed
    case .pointInvalidAmount:
      event = .pointInvalid
    default:
      // '결제 대기 아님' 은 코드 없이 400 으로 온다. 이미 결제됐을 수 있어 상태를 다시 본다.
      if let state = try? await target.fetchEntryState(), state != .payable {
        handleEntryState(state)
      } else {
        self.error = serverError.toMercuryError() ?? MercuryError(.unknown)
      }
    }
  }

  private func resolveLostApproval(_ error: Error) async {
    do {
      if case .paid(let orderID) = try await target.fetchEntryState() {
        event = .completed(orderID: orderID)
      } else {
        event = .paymentFailed
      }
    } catch {
      // 확인도 못 하면 결제 여부를 단정할 수 없어 일반 오류로 알리고, 다시 시도하면 서버가 판단한다.
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  private static func number(from text: String) -> Int {
    Int(text.filter(\.isNumber).prefix(9)) ?? 0
  }

  private static func floorToUnit(_ value: Int) -> Int {
    max(value, 0) / pointUnit * pointUnit
  }
}

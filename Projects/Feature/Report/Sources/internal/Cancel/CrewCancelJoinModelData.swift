//
//  CrewCancelJoinModelData.swift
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
final class CrewCancelJoinModelData {
  // MARK: - internal property
  var preview: CrewRefundPreview?
  var schedule: CrewSchedule?
  /// 취소 사유는 선택이다. 같은 사유를 다시 누르면 고른 것을 푼다.
  var reason: CrewCancelReasonType?
  var note = ""
  var isLoading = false
  var isCancelling = false
  var error: Error?
  /// 화면이 팝업이나 이동으로 처리한 뒤 nil 로 돌린다.
  var event: CrewCancelJoinEventType?

  static let noteLimit = 300

  /// 참가비 = 결제수단으로 낸 금액 + 포인트로 낸 금액
  var fee: Int {
    guard let preview else { return 0 }
    return preview.paidAmount + preview.usedPoint
  }

  /// 기타일 때만 글을 보낸다.
  var trimmedNote: String? {
    guard reason == .etc else { return nil }
    let trimmed = note.trimmingCharacters(in: .whitespacesAndNewlines)
    return trimmed.isEmpty ? nil : String(trimmed.prefix(Self.noteLimit))
  }

  // MARK: - private property
  private let matchID: Int
  private let scheduleID: Int
  private let crewMatchUsecase: CrewMatchUsecasable
  private let crewScheduleUsecase: CrewScheduleUsecasable

  // MARK: - life cycle
  init(
    matchID: Int,
    scheduleID: Int,
    crewMatchUsecase: CrewMatchUsecasable,
    crewScheduleUsecase: CrewScheduleUsecasable
  ) {
    self.matchID = matchID
    self.scheduleID = scheduleID
    self.crewMatchUsecase = crewMatchUsecase
    self.crewScheduleUsecase = crewScheduleUsecase
  }

  // MARK: - internal method

  func onAppear() async {
    guard preview == nil else { return }
    isLoading = true
    defer { isLoading = false }
    do {
      async let scheduleTask = crewScheduleUsecase.fetchSchedule(id: scheduleID)
      let preview = try await crewMatchUsecase.fetchRefundPreview(matchId: matchID)
      schedule = try await scheduleTask
      self.preview = preview
      // 모집이 마감돼 취소할 수 없으면 환불 내역 대신 안내를 띄운다.
      if !preview.isCancellable {
        event = .notCancellable
      }
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  func select(_ reason: CrewCancelReasonType) {
    self.reason = self.reason == reason ? nil : reason
  }

  func updateNote(_ text: String) {
    note = String(text.prefix(Self.noteLimit))
  }

  func cancel() async {
    guard !isCancelling else { return }
    isCancelling = true
    defer { isCancelling = false }
    do {
      _ = try await crewMatchUsecase.cancelMatch(matchId: matchID, reason: reason, note: trimmedNote)
      event = .cancelled
    } catch let serverError as CrewServerError where serverError.code == .crewMatchNotCancellable {
      event = .notCancellable
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }
}

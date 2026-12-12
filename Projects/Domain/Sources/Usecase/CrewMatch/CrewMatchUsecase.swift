//
//  CrewMatchUsecase.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation

public final class CrewMatchUsecase: CrewMatchUsecasable {

  /// 스펙 기본값과 같은 페이지 크기
  private let pageSize = 10
  private let maxCancelNoteLength = 300
  private let pointUnit = 100
  private let repository: CrewMatchRepositoriable

  public init(repository: CrewMatchRepositoriable) {
    self.repository = repository
  }

  public func applyMatch(scheduleId: Int, participantCount: Int) async throws -> CrewMatchApplication {
    guard participantCount >= 1 else {
      throw MercuryError(.crewInvalidRequest)
    }
    return try await repository.applyMatch(scheduleId: scheduleId, participantCount: participantCount)
  }

  public func fetchMatches(tab: CrewMatchTabType?, cursor: Int?) async throws -> CrewCursorPage<CrewMatch> {
    try await repository.fetchMatches(tab: tab, cursor: cursor, size: pageSize)
  }

  public func fetchMatchSummary() async throws -> CrewMatchSummary {
    try await repository.fetchMatchSummary()
  }

  public func fetchMatch(id: Int) async throws -> CrewMatch {
    try await repository.fetchMatch(id: id)
  }

  public func fetchRefundPreview(matchId: Int) async throws -> CrewRefundPreview {
    try await repository.fetchRefundPreview(matchId: matchId)
  }

  public func cancelMatch(matchId: Int, reason: CrewCancelReasonType?, note: String?) async throws -> CrewMatch {
    // 글은 기타 사유일 때만 남긴다.
    let trimmed = reason == .etc ? note?.trimmingCharacters(in: .whitespacesAndNewlines) : nil
    let note = trimmed?.isEmpty == false ? trimmed : nil
    guard (note?.count ?? 0) <= maxCancelNoteLength else {
      throw MercuryError(.crewInvalidRequest)
    }
    return try await repository.cancelMatch(matchId: matchId, reason: reason, note: note)
  }

  public func preparePayment(matchId: Int, usePoint: Int) async throws -> CrewPaymentPreparation {
    guard usePoint >= 0, usePoint % pointUnit == 0 else {
      throw CrewServerError(code: .pointInvalidAmount, statusCode: 400)
    }
    return try await repository.preparePayment(matchId: matchId, usePoint: usePoint)
  }

  public func pay(matchId: Int, paymentNo: String?, payToken: String?, usePoint: Int?) async throws -> CrewOrder {
    try await repository.pay(matchId: matchId, paymentNo: paymentNo, payToken: payToken, usePoint: usePoint)
  }
}

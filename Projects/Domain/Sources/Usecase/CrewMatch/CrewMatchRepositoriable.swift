//
//  CrewMatchRepositoriable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public protocol CrewMatchRepositoriable {
  func applyMatch(scheduleId: Int, participantCount: Int) async throws -> CrewMatchApplication
  func fetchMatches(tab: CrewMatchTabType?, cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewMatch>
  func fetchMatchSummary() async throws -> CrewMatchSummary
  func fetchMatch(id: Int) async throws -> CrewMatch
  func fetchRefundPreview(matchId: Int) async throws -> CrewRefundPreview
  func cancelMatch(matchId: Int, reason: CrewCancelReasonType?, note: String?) async throws -> CrewMatch
  func preparePayment(matchId: Int, usePoint: Int) async throws -> CrewPaymentPreparation
  func pay(matchId: Int, paymentNo: String?, payToken: String?, usePoint: Int?) async throws -> CrewOrder
}

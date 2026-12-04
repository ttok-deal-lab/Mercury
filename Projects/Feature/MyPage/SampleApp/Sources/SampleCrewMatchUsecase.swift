//
//  SampleCrewMatchUsecase.swift
//  MyPageSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 설정 탭은 참여 중 건수(요약)만 쓴다. failsSummary 면 요약 조회가 실패한다.
struct SampleCrewMatchUsecase: CrewMatchUsecasable {
  var inProgressCount = 3
  var failsSummary = false

  func applyMatch(scheduleId: Int, participantCount: Int) async throws -> CrewMatchApplication {
    throw SampleUnavailableError(function: "applyMatch")
  }

  func fetchMatches(tab: CrewMatchTabType?, cursor: Int?) async throws -> CrewCursorPage<CrewMatch> {
    throw SampleUnavailableError(function: "fetchMatches")
  }

  func fetchMatchSummary() async throws -> CrewMatchSummary {
    if failsSummary { throw SampleUnavailableError(function: "fetchMatchSummary") }
    return CrewMatchSummary(
      inProgressCount: inProgressCount,
      first: nil,
      completedCount: 2,
      myReportCount: 1,
      leaderReportCount: 1
    )
  }

  func fetchMatch(id: Int) async throws -> CrewMatch {
    throw SampleUnavailableError(function: "fetchMatch")
  }

  func fetchRefundPreview(matchId: Int) async throws -> CrewRefundPreview {
    throw SampleUnavailableError(function: "fetchRefundPreview")
  }

  func cancelMatch(matchId: Int, reason: CrewCancelReasonType?, note: String?) async throws -> CrewMatch {
    throw SampleUnavailableError(function: "cancelMatch")
  }

  func preparePayment(matchId: Int, usePoint: Int) async throws -> CrewPaymentPreparation {
    throw SampleUnavailableError(function: "preparePayment")
  }

  func pay(matchId: Int, paymentNo: String?, payToken: String?, usePoint: Int?) async throws -> CrewOrder {
    throw SampleUnavailableError(function: "pay")
  }
}

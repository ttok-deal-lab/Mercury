//
//  SampleCrewMatchUsecase.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 샘플앱용 CrewMatchUsecasable. 화면을 만드는 story 에서 필요한 응답을 채운다.
final class SampleCrewMatchUsecase: CrewMatchUsecasable, @unchecked Sendable {
  static let shared = SampleCrewMatchUsecase()

  func applyMatch(scheduleId: Int, participantCount: Int) async throws -> CrewMatchApplication {
    throw SampleUnavailableError(function: "applyMatch")
  }

  func fetchMatches(tab: CrewMatchTabType?, cursor: Int?) async throws -> CrewCursorPage<CrewMatch> {
    throw SampleUnavailableError(function: "fetchMatches")
  }

  func fetchMatchSummary() async throws -> CrewMatchSummary {
    throw SampleUnavailableError(function: "fetchMatchSummary")
  }

  func fetchMatch(id: Int) async throws -> CrewMatch {
    guard let match = SampleCrewMemberFixture.match(id: id) else {
      throw SampleUnavailableError(function: "fetchMatch")
    }
    return match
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

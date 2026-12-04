//
//  SampleCrewPointUsecase.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 샘플앱용 CrewPointUsecasable. 화면을 만드는 story 에서 필요한 응답을 채운다.
final class SampleCrewPointUsecase: CrewPointUsecasable, @unchecked Sendable {
  static let shared = SampleCrewPointUsecase()

  func fetchBalance() async throws -> CrewPointBalance {
    CrewPointBalance(balance: SampleCrewJoinFixture.pointBalance, expiringSoonAmount: 0, expiringSoonAt: nil)
  }

  func fetchEntries(type: CrewPointEntryType?, cursor: Int?) async throws -> CrewCursorPage<CrewPointEntry> {
    throw SampleUnavailableError(function: "fetchEntries")
  }
}

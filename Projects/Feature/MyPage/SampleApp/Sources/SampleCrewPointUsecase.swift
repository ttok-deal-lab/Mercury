//
//  SampleCrewPointUsecase.swift
//  MyPageSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 설정 탭은 보유 포인트만 쓴다.
struct SampleCrewPointUsecase: CrewPointUsecasable {
  var balance = 1_000
  var failsBalance = false

  func fetchBalance() async throws -> CrewPointBalance {
    if failsBalance { throw SampleUnavailableError(function: "fetchBalance") }
    return CrewPointBalance(balance: balance, expiringSoonAmount: 0, expiringSoonAt: nil)
  }

  func fetchEntries(type: CrewPointEntryType?, cursor: Int?) async throws -> CrewCursorPage<CrewPointEntry> {
    throw SampleUnavailableError(function: "fetchEntries")
  }
}

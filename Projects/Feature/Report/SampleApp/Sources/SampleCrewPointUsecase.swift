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

  /// 실행 인자 `-pointBalance <정수>` 로 보유 포인트를 바꾼다 (결제 B4-1 샘플은 16000).
  func fetchBalance() async throws -> CrewPointBalance {
    let defaults = UserDefaults.standard
    let balance = defaults.object(forKey: "pointBalance") == nil ? SampleCrewJoinFixture.pointBalance : defaults.integer(forKey: "pointBalance")
    return CrewPointBalance(balance: balance, expiringSoonAmount: 0, expiringSoonAt: nil)
  }

  func fetchEntries(type: CrewPointEntryType?, cursor: Int?) async throws -> CrewCursorPage<CrewPointEntry> {
    throw SampleUnavailableError(function: "fetchEntries")
  }
}

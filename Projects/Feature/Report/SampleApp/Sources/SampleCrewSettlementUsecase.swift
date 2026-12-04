//
//  SampleCrewSettlementUsecase.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 샘플앱용 CrewSettlementUsecasable. 화면을 만드는 story 에서 필요한 응답을 채운다.
final class SampleCrewSettlementUsecase: CrewSettlementUsecasable, @unchecked Sendable {
  static let shared = SampleCrewSettlementUsecase()

  func fetchSettlement(year: Int?, month: Int?) async throws -> CrewLeaderSettlement {
    throw SampleUnavailableError(function: "fetchSettlement")
  }
}

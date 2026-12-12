//
//  CrewSettlementUsecase.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation

public final class CrewSettlementUsecase: CrewSettlementUsecasable {

  private let repository: CrewSettlementRepositoriable

  public init(repository: CrewSettlementRepositoriable) {
    self.repository = repository
  }

  public func fetchSettlement(year: Int?, month: Int?) async throws -> CrewLeaderSettlement {
    guard let year, let month else {
      return try await repository.fetchSettlement(yearMonth: nil)
    }
    guard (1...12).contains(month) else {
      throw MercuryError(.crewInvalidRequest)
    }
    return try await repository.fetchSettlement(yearMonth: String(format: "%04d-%02d", year, month))
  }
}

//
//  CrewSettlementRepository.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

public final class CrewSettlementRepository: CrewSettlementRepositoriable {
  private let signInInformation = MercuryContainer.shared.resolve(SignInInformationReadable.self)

  public init() { }

  public func fetchSettlement(yearMonth: String?) async throws -> CrewLeaderSettlement {
    let userID = try currentUserID()
    do {
      return try await CrewSettlementAPI.monthly(userID: userID, yearMonth: yearMonth)
        .request(CrewLeaderSettlementDTO.self)
        .toCrewLeaderSettlement()
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  // MARK: - private method

  private func currentUserID() throws -> Int {
    guard let userID = signInInformation.userInfo?.id else {
      throw MercuryError(.notFoundUser)
    }
    return userID
  }
}

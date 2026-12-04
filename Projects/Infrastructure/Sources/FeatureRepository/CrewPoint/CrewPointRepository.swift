//
//  CrewPointRepository.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

public final class CrewPointRepository: CrewPointRepositoriable {
  private let signInInformation = MercuryContainer.shared.resolve(SignInInformationReadable.self)

  public init() { }

  public func fetchBalance() async throws -> CrewPointBalance {
    let userID = try currentUserID()
    do {
      return try await CrewPointAPI.balance(userID: userID)
        .request(CrewPointBalanceDTO.self)
        .toCrewPointBalance()
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func fetchEntries(type: CrewPointEntryType?, cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewPointEntry> {
    let userID = try currentUserID()
    do {
      return try await CrewPointAPI.entries(userID: userID, type: type?.rawValue, cursor: cursor, size: size)
        .request(CrewCursorPageDTO<CrewPointEntryDTO>.self)
        .toPage { $0.toCrewPointEntry() }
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

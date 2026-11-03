//
//  CrewLeaderUsecase.swift
//  Domain
//
//  Created by 최수훈 on 10/10/26.
//

import Foundation

import AppFoundation

public final class CrewLeaderUsecase: CrewLeaderUsecasable {
  
  private let repository: CrewLeaderRepositoriable
  
  public init(repository: CrewLeaderRepositoriable) {
    self.repository = repository
  }
  
  public func fetchMyCrewLeaderInfo() async throws -> CrewLeaderInfo? {
    try await repository.fetchMyCrewLeaderInfo()
  }
  
  public func applyCrewLeader(_ request: CrewLeaderApplyRequest) async throws -> CrewLeaderInfo {
    if let file = request.portfolioFile, file.data.count > CrewAttachmentFile.maxByteCount {
      throw MercuryError(.crewFileTooLarge)
    }
    return try await repository.applyCrewLeader(request)
  }
}

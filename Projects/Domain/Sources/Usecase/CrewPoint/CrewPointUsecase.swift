//
//  CrewPointUsecase.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public final class CrewPointUsecase: CrewPointUsecasable {

  /// 스펙 기본값과 같은 페이지 크기
  private let pageSize = 20
  private let repository: CrewPointRepositoriable

  public init(repository: CrewPointRepositoriable) {
    self.repository = repository
  }

  public func fetchBalance() async throws -> CrewPointBalance {
    try await repository.fetchBalance()
  }

  public func fetchEntries(type: CrewPointEntryType?, cursor: Int?) async throws -> CrewCursorPage<CrewPointEntry> {
    try await repository.fetchEntries(type: type, cursor: cursor, size: pageSize)
  }
}

//
//  CrewPointRepositoriable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public protocol CrewPointRepositoriable {
  func fetchBalance() async throws -> CrewPointBalance
  func fetchEntries(type: CrewPointEntryType?, cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewPointEntry>
}

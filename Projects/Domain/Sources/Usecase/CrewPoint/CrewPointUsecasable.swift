//
//  CrewPointUsecasable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public protocol CrewPointUsecasable {
  func fetchBalance() async throws -> CrewPointBalance
  /// 포인트 내역. 종류가 없으면 전체. 적립(earn)으로 찾으면 돌려받은 포인트도 함께 온다.
  func fetchEntries(type: CrewPointEntryType?, cursor: Int?) async throws -> CrewCursorPage<CrewPointEntry>
}

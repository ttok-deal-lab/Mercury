//
//  CrewSettlementRepositoriable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public protocol CrewSettlementRepositoriable {
  /// yearMonth 는 yyyy-MM. nil 이면 서버가 다음 달로 본다.
  func fetchSettlement(yearMonth: String?) async throws -> CrewLeaderSettlement
}

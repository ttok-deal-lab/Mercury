//
//  CrewSettlementUsecasable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public protocol CrewSettlementUsecasable {
  /// 크루장 월 정산. 연, 월을 주지 않으면 다음 달(지급 예정) 정산을 돌려준다.
  func fetchSettlement(year: Int?, month: Int?) async throws -> CrewLeaderSettlement
}

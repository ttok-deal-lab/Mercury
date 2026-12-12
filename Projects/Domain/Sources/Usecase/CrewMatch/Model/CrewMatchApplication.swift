//
//  CrewMatchApplication.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 참가 신청 결과. 유료 크루는 결제 대기 신청과 주문이, 무료 크루는 바로 확정된 신청이 온다.
public struct CrewMatchApplication: Sendable {
  public let match: CrewMatch
  public let order: CrewOrder?

  public init(match: CrewMatch, order: CrewOrder?) {
    self.match = match
    self.order = order
  }
}

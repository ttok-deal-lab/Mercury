//
//  CrewPointBalanceDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewPointBalanceDTO: Decodable {
  let balance: Int?
  let expiringSoon: CrewPointExpiringSoonDTO?

  func toCrewPointBalance() -> CrewPointBalance {
    CrewPointBalance(
      balance: balance ?? 0,
      expiringSoonAmount: expiringSoon?.amount ?? 0,
      expiringSoonAt: CrewDateFormat.parseDateTime(expiringSoon?.expiresAt)
    )
  }
}

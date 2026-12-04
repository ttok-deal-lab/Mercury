//
//  CrewLeaderIntroAutoFillItemDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewLeaderIntroAutoFillItemDTO: Decodable {
  let token: String?
  let label: String?
  let value: String?

  func toCrewIntroAutoFillItem() -> CrewIntroAutoFillItem? {
    guard let token, !token.isEmpty else { return nil }
    return CrewIntroAutoFillItem(token: token, label: label ?? token, value: value ?? "")
  }
}

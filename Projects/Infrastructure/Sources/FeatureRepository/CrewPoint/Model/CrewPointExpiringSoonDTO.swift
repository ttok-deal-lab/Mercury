//
//  CrewPointExpiringSoonDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

struct CrewPointExpiringSoonDTO: Decodable {
  let amount: Int?
  let expiresAt: String?
}

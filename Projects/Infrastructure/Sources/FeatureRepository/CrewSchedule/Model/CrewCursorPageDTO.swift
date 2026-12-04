//
//  CrewCursorPageDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

import Domain

struct CrewCursorPageDTO<Item: Decodable>: Decodable {
  let content: [Item]?
  let hasNext: Bool?
  let cursor: Int?
  let totalCount: Int?
  
  func toPage<Mapped: Sendable>(_ transform: (Item) -> Mapped?) -> CrewCursorPage<Mapped> {
    CrewCursorPage(
      items: (content ?? []).compactMap(transform),
      hasNext: hasNext ?? false,
      cursor: cursor,
      totalCount: totalCount
    )
  }
}

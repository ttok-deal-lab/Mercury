//
//  CrewLeaderProfilePage.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 탭 하나의 목록과 다음 페이지 커서. 탭을 처음 고를 때 첫 페이지를 받는다.
struct CrewLeaderProfilePage<Item: Identifiable> where Item.ID == Int {
  private(set) var items: [Item] = []
  private(set) var cursor: Int?
  private(set) var hasNext = false
  private(set) var hasLoaded = false

  var isEmpty: Bool {
    hasLoaded && items.isEmpty
  }

  mutating func replace(with page: CrewCursorPage<Item>) {
    items = page.items
    cursor = page.cursor
    hasNext = page.hasNext
    hasLoaded = true
  }

  mutating func append(_ page: CrewCursorPage<Item>) {
    let knownIDs = Set(items.map(\.id))
    items += page.items.filter { !knownIDs.contains($0.id) }
    cursor = page.cursor
    hasNext = page.hasNext
  }

  mutating func update(_ item: Item) {
    items = items.map { $0.id == item.id ? item : $0 }
  }

  mutating func reset() {
    self = CrewLeaderProfilePage()
  }
}

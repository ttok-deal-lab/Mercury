//
//  CrewCursorPage.swift
//  Domain
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

/// 임장크루 API 공통 커서 페이지. cursor 는 다음 요청에 그대로 넘긴다.
public struct CrewCursorPage<Item: Sendable>: Sendable {
  public let items: [Item]
  public let hasNext: Bool
  public let cursor: Int?
  /// 전체 개수. 개수를 쓰는 목록의 첫 페이지에만 오고 그 밖에는 nil
  public let totalCount: Int?

  public init(items: [Item], hasNext: Bool, cursor: Int?, totalCount: Int? = nil) {
    self.items = items
    self.hasNext = hasNext
    self.cursor = cursor
    self.totalCount = totalCount
  }
}

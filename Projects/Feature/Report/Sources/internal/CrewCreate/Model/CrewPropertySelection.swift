//
//  CrewPropertySelection.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 찜한 물건, 물건 검색에서 고르는 상태. 1/3 에 이미 있는 물건은 순서 번호만 보이고 여기서는 뺄 수 없다.
/// 새로 고른 물건은 고른 순서대로 그 뒤 번호를 받는다 (고른 순서 = 방문 순서).
struct CrewPropertySelection {
  /// 1/3 에 이미 있는 물건 (방문 순서)
  let lockedIDs: [Int]
  /// 여기서 새로 고른 물건 (고른 순서)
  private(set) var newIDs: [Int] = []

  static let maxCount = 10

  var totalCount: Int {
    lockedIDs.count + newIDs.count
  }

  var isFull: Bool {
    totalCount >= Self.maxCount
  }

  /// 순서 번호 (1부터). 고르지 않았으면 nil
  func order(of id: Int) -> Int? {
    if let index = lockedIDs.firstIndex(of: id) {
      return index + 1
    }
    if let index = newIDs.firstIndex(of: id) {
      return lockedIDs.count + index + 1
    }
    return nil
  }

  func isLocked(_ id: Int) -> Bool {
    lockedIDs.contains(id)
  }

  /// 고르거나 고른 것을 푼다. 10개가 찼으면 false
  mutating func toggle(_ id: Int) -> Bool {
    guard !isLocked(id) else { return true }
    if let index = newIDs.firstIndex(of: id) {
      newIDs.remove(at: index)
      return true
    }
    guard !isFull else { return false }
    newIDs.append(id)
    return true
  }
}

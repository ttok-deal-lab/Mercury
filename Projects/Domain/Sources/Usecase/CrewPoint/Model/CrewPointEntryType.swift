//
//  CrewPointEntryType.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public enum CrewPointEntryType: String, Sendable, CaseIterable {
  /// 적립
  case earn = "EARN"
  /// 사용
  case use = "USE"
  /// 환불로 돌려받음
  case `return` = "RETURN"
  /// 소멸
  case expire = "EXPIRE"

  /// 내역에서 더하는 쪽인지 (적립, 돌려받음)
  public var isIncrease: Bool {
    switch self {
    case .earn, .return: true
    case .use, .expire: false
    }
  }
}

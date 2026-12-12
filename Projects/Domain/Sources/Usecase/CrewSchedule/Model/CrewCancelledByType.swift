//
//  CrewCancelledByType.swift
//  Domain
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

/// 크루를 취소한 쪽
public enum CrewCancelledByType: String, Sendable, CaseIterable {
  /// 크루장
  case leader = "LEADER"
  /// 운영 사정 (운영 취소, 크루장 정지)
  case `operator` = "OPERATOR"
}

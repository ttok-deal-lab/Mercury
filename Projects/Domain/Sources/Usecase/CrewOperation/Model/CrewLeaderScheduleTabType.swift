//
//  CrewLeaderScheduleTabType.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루장 센터의 내 크루 칩
public enum CrewLeaderScheduleTabType: String, Sendable, CaseIterable {
  /// 작성 중
  case draft = "DRAFT"
  /// 모집중 (모집예정 포함)
  case recruiting = "RECRUITING"
  /// 성사, 완료
  case done = "DONE"
  /// 취소 (미성사 포함)
  case cancelled = "CANCELLED"
}

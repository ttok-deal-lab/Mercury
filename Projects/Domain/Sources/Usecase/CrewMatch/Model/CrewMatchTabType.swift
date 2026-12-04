//
//  CrewMatchTabType.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 내 크루 탭
public enum CrewMatchTabType: String, Sendable, CaseIterable {
  /// 진행 중 (결제 대기, 참가 확정)
  case inProgress = "IN_PROGRESS"
  /// 완료된 임장
  case completed = "COMPLETED"
  /// 취소/환불
  case cancelled = "CANCELLED"
}

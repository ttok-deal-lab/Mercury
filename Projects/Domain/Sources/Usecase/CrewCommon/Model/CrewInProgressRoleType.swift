//
//  CrewInProgressRoleType.swift
//  Domain
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

public enum CrewInProgressRoleType: String, Sendable, CaseIterable {
  /// 크루장: 모집예정, 모집 중, 성사 크루가 있음
  case leader = "LEADER"
  /// 크루원: 결제 대기, 참가 확정이 있음
  case member = "MEMBER"
}

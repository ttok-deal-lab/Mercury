//
//  CrewInProgressDetail.swift
//  Domain
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

/// 탈퇴, 크루장 등록 취소를 막은 진행 중 크루 (409 CREW_IN_PROGRESS 의 detail)
public struct CrewInProgressDetail: Sendable, Equatable {
  /// 막힌 쪽. 크루장이면서 크루원이면 leader
  public let role: CrewInProgressRoleType
  /// 크루장: 진행 중인 내 크루 수, 크루원: 진행 중인 참가 수
  public let count: Int

  public init(role: CrewInProgressRoleType, count: Int) {
    self.role = role
    self.count = count
  }
}

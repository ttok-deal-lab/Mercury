//
//  CrewViewerRoleType.swift
//  Domain
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

/// 크루를 보는 사람의 역할
public enum CrewViewerRoleType: String, Sendable, CaseIterable {
  /// 이 크루의 크루장
  case leader = "LEADER"
  /// 이 크루에 신청이 있음 (취소 포함, 상태는 match 로 본다)
  case member = "MEMBER"
  case guest = "GUEST"
}

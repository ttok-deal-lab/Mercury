//
//  ReportTabRoleType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import UIComponent

/// 임장크루 탭 위쪽 역할 칩 (D3-1). 크루장으로 운영 중인 크루와 크루원으로 참여 중인 크루가 모두 있을 때만 보인다.
enum ReportTabRoleType: String, CaseIterable {
  case leader
  case member

  var title: String {
    switch self {
    case .leader: L10n.crewDetailLeader
    case .member: L10n.reportLeaderCenterCrewMember
    }
  }
}

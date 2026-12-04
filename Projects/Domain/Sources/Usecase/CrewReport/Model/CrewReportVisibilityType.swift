//
//  CrewReportVisibilityType.swift
//  Domain
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

/// 크루원 보고서 공개 범위
public enum CrewReportVisibilityType: String, Sendable, CaseIterable {
  /// 전체 공개
  case `public` = "PUBLIC"
  /// 크루원만: 크루장과 그 크루에 보고서를 낸 크루원 (기본)
  case crewOnly = "CREW_ONLY"
}

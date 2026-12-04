//
//  CrewContentReportTargetType.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 신고 대상 종류
public enum CrewContentReportTargetType: String, Sendable, CaseIterable {
  case crewComment = "CREW_COMMENT"
  case crewReview = "CREW_REVIEW"
  case user = "USER"
}

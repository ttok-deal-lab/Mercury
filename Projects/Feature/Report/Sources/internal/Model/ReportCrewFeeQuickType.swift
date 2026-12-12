//
//  ReportCrewFeeQuickType.swift
//  Report
//
//  Created by 최수훈 on 10/25/26.
//

import Foundation

/// 참가비 시트 빠른 선택
enum ReportCrewFeeQuickType: CaseIterable {
  case free
  case under10k
  case under30k
  case under50k

  var range: ReportCrewFeeRange {
    switch self {
    case .free: ReportCrewFeeRange(lower: 0, upper: 0)
    case .under10k: ReportCrewFeeRange(lower: 0, upper: 10_000)
    case .under30k: ReportCrewFeeRange(lower: 0, upper: 30_000)
    case .under50k: ReportCrewFeeRange(lower: 0, upper: 50_000)
    }
  }

  var title: String {
    range.title
  }
}

//
//  CrewCreateRecruitSheetType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 2/3 에서 여는 시트
enum CrewCreateRecruitSheetType: String, Identifiable {
  case region
  case scheduleDate
  case startTime
  case endTime
  case recruitStartDate
  case recruitEndDate

  var id: String { rawValue }
}

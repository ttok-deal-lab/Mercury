//
//  CrewCreateResultType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루 만들기를 마친 방식. 임시저장은 크루장 센터로, 모집 시작은 그 크루로 간다.
enum CrewCreateResultType {
  case draftSaved
  case published(scheduleID: Int)
}

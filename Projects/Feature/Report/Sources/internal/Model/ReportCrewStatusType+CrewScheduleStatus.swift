//
//  ReportCrewStatusType+CrewScheduleStatus.swift
//  Report
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

import Domain

extension ReportCrewStatusType {
  /// 삭제(DELETED) 는 목록에 오지 않지만 오면 취소로 본다.
  init(_ status: CrewScheduleStatusType?) {
    switch status {
    case .draft: self = .draft
    case .upcoming: self = .upcoming
    case .recruiting, .none: self = .recruiting
    case .closed: self = .success
    case .completed: self = .completed
    case .failed: self = .failed
    case .cancelled, .deleted: self = .cancelled
    }
  }
}

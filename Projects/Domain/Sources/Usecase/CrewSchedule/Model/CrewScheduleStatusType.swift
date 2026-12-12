//
//  CrewScheduleStatusType.swift
//  Domain
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

public enum CrewScheduleStatusType: String, Sendable, CaseIterable {
  /// 작성 중 (크루장만 보임)
  case draft = "DRAFT"
  /// 모집예정: 게시했지만 모집 시작 전. 참가 신청 불가
  case upcoming = "UPCOMING"
  case recruiting = "RECRUITING"
  /// 성사
  case closed = "CLOSED"
  /// 미성사 · 전액 환불
  case failed = "FAILED"
  case completed = "COMPLETED"
  case cancelled = "CANCELLED"
  case deleted = "DELETED"
}

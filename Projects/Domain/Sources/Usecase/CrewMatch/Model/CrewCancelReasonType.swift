//
//  CrewCancelReasonType.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 참가 취소 사유 (선택)
public enum CrewCancelReasonType: String, Sendable, CaseIterable {
  /// 일정이 맞지 않아요
  case scheduleConflict = "SCHEDULE_CONFLICT"
  /// 다른 크루에 참여해요
  case joinedOther = "JOINED_OTHER"
  /// 기타. 글(300자 이내)을 함께 보낼 수 있다.
  case etc = "ETC"
}

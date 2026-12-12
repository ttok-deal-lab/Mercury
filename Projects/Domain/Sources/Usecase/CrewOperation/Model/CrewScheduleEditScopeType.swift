//
//  CrewScheduleEditScopeType.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 모집 글에서 고칠 수 있는 범위. 서버가 크루 상태에 따라 받는 항목이 다르다.
public enum CrewScheduleEditScopeType: Sendable {
  /// 작성 중, 모집예정: 모든 항목
  case all
  /// 모집 중: 임장일, 시간, 모임 장소, 준비사항만
  case meetingOnly
}

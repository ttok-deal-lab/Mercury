//
//  CrewNoticeAuthorType.swift
//  Domain
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

/// 크루장 공지 작성자 구분
public enum CrewNoticeAuthorType: String, Sendable, CaseIterable {
  /// 크루장이 쓴 공지
  case leader = "LEADER"
  /// 자동 공지 (임장일, 시간, 모임 장소, 준비사항 변경)
  case system = "SYSTEM"
}

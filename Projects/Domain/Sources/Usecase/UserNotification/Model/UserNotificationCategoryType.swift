//
//  UserNotificationCategoryType.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 알림 목록의 구분 칩
public enum UserNotificationCategoryType: Sendable, CaseIterable {
  /// 임장크루 (참가, 성사, 취소, 공지, 보고서, 리워드, 포인트)
  case crew
  /// 관심 매물, 관심 지역
  case interest
  /// 그 밖 (댓글 등)
  case other
}

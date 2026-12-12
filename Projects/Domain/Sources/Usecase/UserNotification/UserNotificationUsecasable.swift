//
//  UserNotificationUsecasable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public protocol UserNotificationUsecasable {
  /// 받은 알림 (최신순)
  func fetchNotifications() async throws -> [UserNotification]
  /// 아직 확인하지 않은 알림 수 (알림 아이콘의 표시)
  func fetchUnreadCount() async throws -> Int
}

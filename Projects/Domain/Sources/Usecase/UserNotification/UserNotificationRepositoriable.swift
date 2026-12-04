//
//  UserNotificationRepositoriable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public protocol UserNotificationRepositoriable {
  func fetchNotifications() async throws -> [UserNotification]
  func fetchUnreadCount() async throws -> Int
}

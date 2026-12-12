//
//  UserNotificationUsecase.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public final class UserNotificationUsecase: UserNotificationUsecasable {

  private let repository: UserNotificationRepositoriable

  public init(repository: UserNotificationRepositoriable) {
    self.repository = repository
  }

  public func fetchNotifications() async throws -> [UserNotification] {
    let notifications = try await repository.fetchNotifications()
    // 서버 순서가 바뀌어도 최신이 위에 오게 한다.
    return notifications.sorted { ($0.createdAt ?? .distantPast) > ($1.createdAt ?? .distantPast) }
  }

  public func fetchUnreadCount() async throws -> Int {
    try await repository.fetchUnreadCount()
  }
}

//
//  NotificationListModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain

@MainActor
@Observable
final class NotificationListModelData {
  // MARK: - internal property
  /// 받은 알림 전체 (최신순). 구분 칩은 앱에서 거른다.
  private(set) var notifications: [UserNotification] = []
  private(set) var filter: NotificationFilterType = .all
  private(set) var hasLoaded = false
  var error: Error?

  var visibleNotifications: [UserNotification] {
    notifications.filter(filter.includes)
  }

  // MARK: - private property
  private let notificationUsecase: UserNotificationUsecasable

  // MARK: - life cycle
  init(notificationUsecase: UserNotificationUsecasable) {
    self.notificationUsecase = notificationUsecase
  }

  // MARK: - internal method

  /// 화면에 들어올 때마다 다시 받는다. 알림을 눌러 다녀오면 확인 상태가 바뀌어 있을 수 있다.
  func onAppear() async {
    await refresh()
  }

  func refresh() async {
    do {
      notifications = try await notificationUsecase.fetchNotifications()
    } catch {
      if error is CancellationError { return }
      if let urlError = error as? URLError, urlError.code == .cancelled { return }
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
    hasLoaded = true
  }

  func select(_ filter: NotificationFilterType) {
    self.filter = filter
  }
}

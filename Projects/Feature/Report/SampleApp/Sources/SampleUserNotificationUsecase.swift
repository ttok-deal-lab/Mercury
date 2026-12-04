//
//  SampleUserNotificationUsecase.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 샘플앱용 UserNotificationUsecasable. 화면을 만드는 story 에서 필요한 응답을 채운다.
final class SampleUserNotificationUsecase: UserNotificationUsecasable, @unchecked Sendable {
  static let shared = SampleUserNotificationUsecase()

  func fetchNotifications() async throws -> [UserNotification] {
    throw SampleUnavailableError(function: "fetchNotifications")
  }

  func fetchUnreadCount() async throws -> Int {
    throw SampleUnavailableError(function: "fetchUnreadCount")
  }
}

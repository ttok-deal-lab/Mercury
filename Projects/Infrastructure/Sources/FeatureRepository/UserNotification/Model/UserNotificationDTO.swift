//
//  UserNotificationDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 서버 스키마 이름은 Notification
struct UserNotificationDTO: Decodable {
  let id: Int?
  let userId: Int?
  let notificationType: String?
  let triggerName: String?
  let description: String?
  let link: String?
  let status: String?
  let createdAt: String?

  func toUserNotification() -> UserNotification? {
    guard let id else { return nil }
    return UserNotification(
      id: id,
      type: notificationType.flatMap(UserNotificationType.init(rawValue:)),
      title: triggerName ?? "",
      description: description?.nilIfEmpty,
      link: link?.nilIfEmpty,
      isRead: status == "CONFIRMED",
      createdAt: CrewDateFormat.parseDateTime(createdAt)
    )
  }
}

//
//  UserNotification.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 알림 한 건. 제목과 내용은 서버가 화면 문구대로 만들어 준다.
public struct UserNotification: Sendable, Identifiable, Equatable {
  public let id: Int
  /// 앱이 모르는 종류면 nil
  public let type: UserNotificationType?
  public let title: String
  public let description: String?
  /// 누르면 이동할 곳. 예) /crews/12, /my-crews/cancelled, /points
  public let link: String?
  public let isRead: Bool
  public let createdAt: Date?

  /// 모르는 종류는 그 밖으로 본다.
  public var category: UserNotificationCategoryType {
    type?.category ?? .other
  }

  public init(
    id: Int,
    type: UserNotificationType?,
    title: String,
    description: String?,
    link: String?,
    isRead: Bool,
    createdAt: Date?
  ) {
    self.id = id
    self.type = type
    self.title = title
    self.description = description
    self.link = link
    self.isRead = isRead
    self.createdAt = createdAt
  }
}

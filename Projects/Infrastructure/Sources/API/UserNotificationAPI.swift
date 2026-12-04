//
//  UserNotificationAPI.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

enum UserNotificationAPI {
  /// GET /v1/users/{userId}/notification
  case list(userID: Int)
  /// GET /v1/users/{userId}/notification/unconfirmed/count
  case unreadCount(userID: Int)
}

extension UserNotificationAPI: BaseAPI {
  var baseURL: String {
    RestAPIDefine.base(.auth)
  }

  var domain: String? {
    "v1/"
  }

  var path: String {
    switch self {
    case let .list(userID):
      return "users/\(userID)/notification"
    case let .unreadCount(userID):
      return "users/\(userID)/notification/unconfirmed/count"
    }
  }

  var method: Networking.HTTPMethod {
    .get
  }

  var headers: [String: String]? {
    [
      "Content-Type": "application/json",
      "Authorization": MercuryContainer.shared.resolve(SignInInformationReadable.self).accessToken?.value ?? ""
    ]
  }
}

//
//  CrewNoticeAPI.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

enum CrewNoticeAPI {
  /// GET /v1/users/{userId}/schedules/{scheduleId}/notices
  case list(userID: Int, scheduleID: Int, cursor: Int?, size: Int)
  /// POST /v1/users/{userId}/crew-leader/schedules/{scheduleId}/notices
  case create(userID: Int, scheduleID: Int, content: String)
  /// PUT /v1/users/{userId}/crew-leader/schedules/{scheduleId}/notices/{noticeId}
  case update(userID: Int, scheduleID: Int, noticeID: Int, content: String)
  /// DELETE /v1/users/{userId}/crew-leader/schedules/{scheduleId}/notices/{noticeId}
  case delete(userID: Int, scheduleID: Int, noticeID: Int)
}

extension CrewNoticeAPI: BaseAPI {
  var baseURL: String {
    RestAPIDefine.base(.auth)
  }

  var domain: String? {
    "v1/"
  }

  var path: String {
    switch self {
    case let .list(userID, scheduleID, _, _):
      return "users/\(userID)/schedules/\(scheduleID)/notices"
    case let .create(userID, scheduleID, _):
      return "users/\(userID)/crew-leader/schedules/\(scheduleID)/notices"
    case let .update(userID, scheduleID, noticeID, _), let .delete(userID, scheduleID, noticeID):
      return "users/\(userID)/crew-leader/schedules/\(scheduleID)/notices/\(noticeID)"
    }
  }

  var method: Networking.HTTPMethod {
    switch self {
    case .list: return .get
    case .create: return .post
    case .update: return .put
    case .delete: return .delete
    }
  }

  var headers: [String: String]? {
    [
      "Content-Type": "application/json",
      "Authorization": MercuryContainer.shared.resolve(SignInInformationReadable.self).accessToken?.value ?? ""
    ]
  }

  var requestBody: [String: Any]? {
    switch self {
    case let .create(_, _, content), let .update(_, _, _, content):
      return ["content": content]
    case .list, .delete:
      return nil
    }
  }

  var queryParam: [String: Any]? {
    switch self {
    case let .list(_, _, cursor, size):
      var params: [String: Any] = ["size": size]
      params["cursor"] = cursor
      return params
    case .create, .update, .delete:
      return nil
    }
  }
}

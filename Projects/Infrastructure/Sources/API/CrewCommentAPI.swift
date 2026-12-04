//
//  CrewCommentAPI.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

enum CrewCommentAPI {
  /// GET /v1/schedules/{scheduleId}/comments (common)
  case list(userID: Int?, scheduleID: Int, cursor: Int?, size: Int)
  /// POST /v1/users/{userId}/schedules/{scheduleId}/comments
  case create(userID: Int, scheduleID: Int, content: String, parentCommentID: Int?)
  /// PUT /v1/users/{userId}/schedules/{scheduleId}/comments/{commentId}
  case update(userID: Int, scheduleID: Int, commentID: Int, content: String)
  /// DELETE /v1/users/{userId}/schedules/{scheduleId}/comments/{commentId}
  case delete(userID: Int, scheduleID: Int, commentID: Int)
}

extension CrewCommentAPI: BaseAPI {
  var baseURL: String {
    switch self {
    case .list:
      return RestAPIDefine.base(.common)
    case .create, .update, .delete:
      return RestAPIDefine.base(.auth)
    }
  }

  var domain: String? {
    "v1/"
  }

  var path: String {
    switch self {
    case let .list(_, scheduleID, _, _):
      return "schedules/\(scheduleID)/comments"
    case let .create(userID, scheduleID, _, _):
      return "users/\(userID)/schedules/\(scheduleID)/comments"
    case let .update(userID, scheduleID, commentID, _), let .delete(userID, scheduleID, commentID):
      return "users/\(userID)/schedules/\(scheduleID)/comments/\(commentID)"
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
    var headers = [
      "Content-Type": "application/json",
      "Authorization": MercuryContainer.shared.resolve(SignInInformationReadable.self).accessToken?.value ?? ""
    ]
    // common 쪽 조회는 보는 사람을 이 헤더로 구분한다 (내가 차단한 사용자의 댓글 제외).
    if case let .list(userID, _, _, _) = self, let userID {
      headers["X-USER-ID"] = "\(userID)"
    }
    return headers
  }

  var requestBody: [String: Any]? {
    switch self {
    case let .create(_, scheduleID, content, parentCommentID):
      var body: [String: Any] = ["crewScheduleId": scheduleID, "content": content]
      body["parentCommentId"] = parentCommentID
      return body
    case let .update(_, _, _, content):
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

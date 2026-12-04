//
//  CrewOperationAPI.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

enum CrewOperationAPI {
  /// POST /v1/users/{userId}/crew-leader/schedules/prefill
  case prefill(userID: Int, propertyIds: [Int])
  /// POST /v1/users/{userId}/crew-leader/schedules
  case create(userID: Int, body: [String: Any])
  /// PUT /v1/users/{userId}/crew-leader/schedules/{scheduleId}
  case update(userID: Int, scheduleID: Int, body: [String: Any])
  /// PUT /v1/users/{userId}/crew-leader/schedules/{scheduleId}/properties
  case setProperties(userID: Int, scheduleID: Int, propertyIds: [Int])
  /// POST /v1/users/{userId}/crew-leader/schedules/{scheduleId}/publish
  case publish(userID: Int, scheduleID: Int)
  /// DELETE /v1/users/{userId}/crew-leader/schedules/{scheduleId}
  case delete(userID: Int, scheduleID: Int)
  /// POST /v1/users/{userId}/crew-leader/schedules/{scheduleId}/cancel
  case cancel(userID: Int, scheduleID: Int, reason: String?)
  /// POST /v1/users/{userId}/crew-leader/schedules/{scheduleId}/complete
  case complete(userID: Int, scheduleID: Int)
  /// GET /v1/users/{userId}/crew-leader/schedules
  case mySchedules(userID: Int, tab: String?, cursor: Int?, size: Int)
  /// GET /v1/users/{userId}/crew-leader/schedules/summary
  case summary(userID: Int)
  /// GET /v1/users/{userId}/crew-leader/schedules/{scheduleId}/matches
  case members(userID: Int, scheduleID: Int, status: String?)
}

extension CrewOperationAPI: BaseAPI {
  var baseURL: String {
    RestAPIDefine.base(.auth)
  }

  var domain: String? {
    "v1/"
  }

  var path: String {
    switch self {
    case let .prefill(userID, _):
      return "users/\(userID)/crew-leader/schedules/prefill"
    case let .create(userID, _), let .mySchedules(userID, _, _, _):
      return "users/\(userID)/crew-leader/schedules"
    case let .update(userID, scheduleID, _), let .delete(userID, scheduleID):
      return "users/\(userID)/crew-leader/schedules/\(scheduleID)"
    case let .setProperties(userID, scheduleID, _):
      return "users/\(userID)/crew-leader/schedules/\(scheduleID)/properties"
    case let .publish(userID, scheduleID):
      return "users/\(userID)/crew-leader/schedules/\(scheduleID)/publish"
    case let .cancel(userID, scheduleID, _):
      return "users/\(userID)/crew-leader/schedules/\(scheduleID)/cancel"
    case let .complete(userID, scheduleID):
      return "users/\(userID)/crew-leader/schedules/\(scheduleID)/complete"
    case let .summary(userID):
      return "users/\(userID)/crew-leader/schedules/summary"
    case let .members(userID, scheduleID, _):
      return "users/\(userID)/crew-leader/schedules/\(scheduleID)/matches"
    }
  }

  var method: Networking.HTTPMethod {
    switch self {
    case .prefill, .create, .publish, .cancel, .complete:
      return .post
    case .update, .setProperties:
      return .put
    case .delete:
      return .delete
    case .mySchedules, .summary, .members:
      return .get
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
    case let .prefill(_, propertyIds), let .setProperties(_, _, propertyIds):
      return ["propertyIds": propertyIds]
    case let .create(_, body), let .update(_, _, body):
      return body
    case let .cancel(_, _, reason):
      return reason.map { ["reason": $0] }
    case .publish, .delete, .complete, .mySchedules, .summary, .members:
      return nil
    }
  }

  var queryParam: [String: Any]? {
    switch self {
    case let .mySchedules(_, tab, cursor, size):
      var params: [String: Any] = ["size": size]
      params["tab"] = tab
      params["cursor"] = cursor
      return params
    case let .members(_, _, status):
      return status.map { ["status": $0] }
    case .prefill, .create, .update, .setProperties, .publish, .delete, .cancel, .complete, .summary:
      return nil
    }
  }
}

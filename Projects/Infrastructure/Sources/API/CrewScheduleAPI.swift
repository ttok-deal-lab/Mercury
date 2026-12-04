//
//  CrewScheduleAPI.swift
//  Infrastructure
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

enum CrewScheduleAPI {
  /// POST /v1/users/{userId}/crew-leader/schedules
  case create(userID: Int, body: [String: Any])
  /// PUT /v1/users/{userId}/crew-leader/schedules/{scheduleId}/properties
  case updateProperties(userID: Int, scheduleID: Int, propertyIds: [Int])
  /// POST /v1/users/{userId}/crew-leader/schedules/{scheduleId}/publish
  case publish(userID: Int, scheduleID: Int)
  /// GET /v1/users/{userId}/crew-leader/schedules
  case mySchedules(userID: Int, cursor: Int?, size: Int)
  /// GET /v1/users/{userId}/matches
  case myMatches(userID: Int, cursor: Int?, size: Int)
  /// GET /v1/schedules (common)
  case search(userID: Int?, query: [String: Any], cursor: Int?, size: Int)
  /// GET /v1/schedules/count (common)
  case count(userID: Int?, query: [String: Any])
  /// GET /v1/schedules/suggestions (common)
  case suggestions(userID: Int?, keyword: String, size: Int)
  /// GET /v1/schedules/{scheduleId} (common)
  case detail(userID: Int, scheduleID: Int)
  /// GET /v1/sales/{salesId}/crews (common)
  case bySales(userID: Int?, salesID: Int)
  /// POST, DELETE /v1/users/{userId}/schedules/{scheduleId}/open-alarm
  case openAlarm(userID: Int, scheduleID: Int, isOn: Bool)
}

extension CrewScheduleAPI: BaseAPI {
  var baseURL: String {
    switch self {
    case .search, .count, .suggestions, .detail, .bySales:
      return RestAPIDefine.base(.common)
    case .create, .updateProperties, .publish, .mySchedules, .myMatches, .openAlarm:
      return RestAPIDefine.base(.auth)
    }
  }

  var domain: String? {
    "v1/"
  }

  var path: String {
    switch self {
    case let .create(userID, _), let .mySchedules(userID, _, _):
      return "users/\(userID)/crew-leader/schedules"
    case let .updateProperties(userID, scheduleID, _):
      return "users/\(userID)/crew-leader/schedules/\(scheduleID)/properties"
    case let .publish(userID, scheduleID):
      return "users/\(userID)/crew-leader/schedules/\(scheduleID)/publish"
    case let .myMatches(userID, _, _):
      return "users/\(userID)/matches"
    case .search:
      return "schedules"
    case .count:
      return "schedules/count"
    case .suggestions:
      return "schedules/suggestions"
    case let .detail(_, scheduleID):
      return "schedules/\(scheduleID)"
    case let .bySales(_, salesID):
      return "sales/\(salesID)/crews"
    case let .openAlarm(userID, scheduleID, _):
      return "users/\(userID)/schedules/\(scheduleID)/open-alarm"
    }
  }

  var method: Networking.HTTPMethod {
    switch self {
    case .create, .publish:
      return .post
    case .updateProperties:
      return .put
    case .mySchedules, .myMatches, .search, .count, .suggestions, .detail, .bySales:
      return .get
    case let .openAlarm(_, _, isOn):
      return isOn ? .post : .delete
    }
  }

  var headers: [String: String]? {
    var headers = [
      "Content-Type": "application/json",
      "Authorization": MercuryContainer.shared.resolve(SignInInformationReadable.self).accessToken?.value ?? ""
    ]
    // common 쪽 크루 조회는 보는 사람을 이 헤더로 구분한다 (작성 중 크루 열람, viewer, 차단한 크루장 제외).
    if let viewerUserID {
      headers["X-USER-ID"] = "\(viewerUserID)"
    }
    return headers
  }

  var requestBody: [String: Any]? {
    switch self {
    case let .create(_, body):
      return body
    case let .updateProperties(_, _, propertyIds):
      return ["propertyIds": propertyIds]
    case .publish, .mySchedules, .myMatches, .search, .count, .suggestions, .detail, .bySales, .openAlarm:
      return nil
    }
  }

  var queryParam: [String: Any]? {
    switch self {
    case let .mySchedules(_, cursor, size), let .myMatches(_, cursor, size):
      var params: [String: Any] = ["size": size]
      params["cursor"] = cursor
      return params
    case let .search(_, query, cursor, size):
      var params = query
      params["size"] = size
      params["cursor"] = cursor
      return params
    case let .count(_, query):
      return query
    case let .suggestions(_, keyword, size):
      return ["keyword": keyword, "size": size]
    case .create, .updateProperties, .publish, .detail, .bySales, .openAlarm:
      return nil
    }
  }

  private var viewerUserID: Int? {
    switch self {
    case let .search(userID, _, _, _), let .count(userID, _), let .suggestions(userID, _, _), let .bySales(userID, _):
      return userID
    case let .detail(userID, _):
      return userID
    case .create, .updateProperties, .publish, .mySchedules, .myMatches, .openAlarm:
      return nil
    }
  }
}

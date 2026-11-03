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
  case search(query: [String: Any], cursor: Int?, size: Int)
  /// GET /v1/schedules/{scheduleId} (common)
  case detail(userID: Int, scheduleID: Int)
}

extension CrewScheduleAPI: BaseAPI {
  var baseURL: String {
    switch self {
    case .search, .detail:
      return RestAPIDefine.base(.common)
    case .create, .updateProperties, .publish, .mySchedules, .myMatches:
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
    case let .detail(_, scheduleID):
      return "schedules/\(scheduleID)"
    }
  }
  
  var method: Networking.HTTPMethod {
    switch self {
    case .create, .publish:
      return .post
    case .updateProperties:
      return .put
    case .mySchedules, .myMatches, .search, .detail:
      return .get
    }
  }
  
  var headers: [String: String]? {
    var headers = [
      "Content-Type": "application/json",
      "Authorization": MercuryContainer.shared.resolve(SignInInformationReadable.self).accessToken?.value ?? ""
    ]
    if case let .detail(userID, _) = self {
      // 크루장 본인이면 DRAFT 크루도 상세를 받을 수 있도록 서버가 요구하는 헤더
      headers["X-USER-ID"] = "\(userID)"
    }
    return headers
  }
  
  var requestBody: [String: Any]? {
    switch self {
    case let .create(_, body):
      return body
    case let .updateProperties(_, _, propertyIds):
      return ["propertyIds": propertyIds]
    case .publish, .mySchedules, .myMatches, .search, .detail:
      return nil
    }
  }
  
  var queryParam: [String: Any]? {
    switch self {
    case let .mySchedules(_, cursor, size), let .myMatches(_, cursor, size):
      var params: [String: Any] = ["size": size]
      params["cursor"] = cursor
      return params
    case let .search(query, cursor, size):
      var params = query
      params["size"] = size
      params["cursor"] = cursor
      return params
    case .create, .updateProperties, .publish, .detail:
      return nil
    }
  }
}

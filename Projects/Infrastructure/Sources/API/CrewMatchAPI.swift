//
//  CrewMatchAPI.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

enum CrewMatchAPI {
  /// POST /v1/users/{userId}/matches
  case apply(userID: Int, scheduleID: Int, participantCount: Int)
  /// GET /v1/users/{userId}/matches
  case list(userID: Int, tab: String?, cursor: Int?, size: Int)
  /// GET /v1/users/{userId}/matches/summary
  case summary(userID: Int)
  /// GET /v1/users/{userId}/matches/{matchId}
  case detail(userID: Int, matchID: Int)
  /// GET /v1/users/{userId}/matches/{matchId}/refund-preview
  case refundPreview(userID: Int, matchID: Int)
  /// POST /v1/users/{userId}/matches/{matchId}/cancel
  case cancel(userID: Int, matchID: Int, body: [String: Any]?)
  /// POST /v1/users/{userId}/matches/{matchId}/payments
  case preparePayment(userID: Int, matchID: Int, usePoint: Int)
  /// POST /v1/users/{userId}/matches/{matchId}/pay
  case pay(userID: Int, matchID: Int, body: [String: Any]?)
}

extension CrewMatchAPI: BaseAPI {
  var baseURL: String {
    RestAPIDefine.base(.auth)
  }

  var domain: String? {
    "v1/"
  }

  var path: String {
    switch self {
    case let .apply(userID, _, _), let .list(userID, _, _, _):
      return "users/\(userID)/matches"
    case let .summary(userID):
      return "users/\(userID)/matches/summary"
    case let .detail(userID, matchID):
      return "users/\(userID)/matches/\(matchID)"
    case let .refundPreview(userID, matchID):
      return "users/\(userID)/matches/\(matchID)/refund-preview"
    case let .cancel(userID, matchID, _):
      return "users/\(userID)/matches/\(matchID)/cancel"
    case let .preparePayment(userID, matchID, _):
      return "users/\(userID)/matches/\(matchID)/payments"
    case let .pay(userID, matchID, _):
      return "users/\(userID)/matches/\(matchID)/pay"
    }
  }

  var method: Networking.HTTPMethod {
    switch self {
    case .apply, .cancel, .preparePayment, .pay:
      return .post
    case .list, .summary, .detail, .refundPreview:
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
    case let .apply(_, scheduleID, participantCount):
      return ["crewScheduleId": scheduleID, "participantCount": participantCount]
    case let .cancel(_, _, body), let .pay(_, _, body):
      return body
    case let .preparePayment(_, _, usePoint):
      return ["usePoint": usePoint]
    case .list, .summary, .detail, .refundPreview:
      return nil
    }
  }

  var queryParam: [String: Any]? {
    switch self {
    case let .list(_, tab, cursor, size):
      var params: [String: Any] = ["size": size]
      params["tab"] = tab
      params["cursor"] = cursor
      return params
    case .apply, .summary, .detail, .refundPreview, .cancel, .preparePayment, .pay:
      return nil
    }
  }
}

//
//  CrewPointAPI.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

enum CrewPointAPI {
  /// GET /v1/users/{userId}/points
  case balance(userID: Int)
  /// GET /v1/users/{userId}/points/entries
  case entries(userID: Int, type: String?, cursor: Int?, size: Int)
}

extension CrewPointAPI: BaseAPI {
  var baseURL: String {
    RestAPIDefine.base(.auth)
  }

  var domain: String? {
    "v1/"
  }

  var path: String {
    switch self {
    case let .balance(userID):
      return "users/\(userID)/points"
    case let .entries(userID, _, _, _):
      return "users/\(userID)/points/entries"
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

  var requestBody: [String: Any]? {
    nil
  }

  var queryParam: [String: Any]? {
    switch self {
    case .balance:
      return nil
    case let .entries(_, type, cursor, size):
      var params: [String: Any] = ["size": size]
      params["type"] = type
      params["cursor"] = cursor
      return params
    }
  }
}

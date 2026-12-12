//
//  CrewCommunityAPI.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

enum CrewCommunityAPI {
  /// POST /v1/users/{userId}/reports/contents
  case report(userID: Int, body: [String: Any])
  /// GET /v1/users/{userId}/blocks
  case blocks(userID: Int, cursor: Int?, size: Int)
  /// POST /v1/users/{userId}/blocks/{targetUserId}
  case block(userID: Int, targetUserID: Int)
  /// DELETE /v1/users/{userId}/blocks/{targetUserId}
  case unblock(userID: Int, targetUserID: Int)
}

extension CrewCommunityAPI: BaseAPI {
  var baseURL: String {
    RestAPIDefine.base(.auth)
  }

  var domain: String? {
    "v1/"
  }

  var path: String {
    switch self {
    case let .report(userID, _):
      return "users/\(userID)/reports/contents"
    case let .blocks(userID, _, _):
      return "users/\(userID)/blocks"
    case let .block(userID, targetUserID), let .unblock(userID, targetUserID):
      return "users/\(userID)/blocks/\(targetUserID)"
    }
  }

  var method: Networking.HTTPMethod {
    switch self {
    case .report, .block: return .post
    case .blocks: return .get
    case .unblock: return .delete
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
    case let .report(_, body):
      return body
    case .blocks, .block, .unblock:
      return nil
    }
  }

  var queryParam: [String: Any]? {
    switch self {
    case let .blocks(_, cursor, size):
      var params: [String: Any] = ["size": size]
      params["cursor"] = cursor
      return params
    case .report, .block, .unblock:
      return nil
    }
  }
}

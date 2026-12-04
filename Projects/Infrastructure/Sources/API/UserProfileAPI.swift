//
//  UserInfoAPI.swift
//  Infrastructure
//
//  Created by 송하민 on 3/30/25.
//

import Foundation

import AppFoundation
import Domain
import Networking

enum UserProfileAPI {
  /// GET /v1/users/{userId}
  case userProfile(userID: Int)
  /// PUT /v1/users/{userId}/nickname (D0-1)
  case changeNickname(userID: Int, nickname: String)
}

extension UserProfileAPI: BaseAPI {
  var baseURL: String {
    RestAPIDefine.base(.auth)
  }

  var domain: String? {
    "v1/"
  }

  var path: String {
    switch self {
    case let .userProfile(userID):
      "users/\(userID)"
    case let .changeNickname(userID, _):
      "users/\(userID)/nickname"
    }
  }

  var method: Networking.HTTPMethod {
    switch self {
    case .userProfile:
      return .get
    case .changeNickname:
      return .put
    }
  }

  var headers: [String : String]? {
    switch self {
    case .userProfile(_):
      return ["Authorization" : MercuryContainer.shared.resolve(SignInInformationReadable.self).accessToken?.value ?? ""]
    case .changeNickname:
      return [
        "Content-Type": "application/json",
        "Authorization": MercuryContainer.shared.resolve(SignInInformationReadable.self).accessToken?.value ?? ""
      ]
    }
  }

  var requestBody: [String: Any]? {
    switch self {
    case .userProfile:
      return nil
    case let .changeNickname(_, nickname):
      return ["nickname": nickname]
    }
  }
}

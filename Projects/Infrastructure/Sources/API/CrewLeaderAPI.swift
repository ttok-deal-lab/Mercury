//
//  CrewLeaderAPI.swift
//  Infrastructure
//
//  Created by 최수훈 on 10/10/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

/// sherbet-auth `임장크루장 관리`
enum CrewLeaderAPI {
  /// GET /v1/users/{userId}/crew-leaders (getMyCrewLeaderInfo)
  case myCrewLeaderInfo(userID: Int)
  /// POST /v1/users/{userId}/crew-leaders (multipart: request JSON + portfolio 파일)
  case apply(userID: Int, form: MultipartFormData)
}

extension CrewLeaderAPI: BaseAPI {
  var baseURL: String {
    RestAPIDefine.base(.auth)
  }
  
  var domain: String? {
    "v1/users/"
  }
  
  var path: String {
    switch self {
    case let .myCrewLeaderInfo(userID), let .apply(userID, _):
      "\(userID)/crew-leaders"
    }
  }
  
  var method: Networking.HTTPMethod {
    switch self {
    case .myCrewLeaderInfo:
      return .get
    case .apply:
      return .post
    }
  }
  
  var headers: [String: String]? {
    let authorization = MercuryContainer.shared.resolve(SignInInformationReadable.self).accessToken?.value ?? ""
    switch self {
    case .myCrewLeaderInfo:
      return ["Authorization": authorization]
    case let .apply(_, form):
      return ["Authorization": authorization, "Content-Type": form.contentType]
    }
  }
  
  var bodyData: Data? {
    switch self {
    case .myCrewLeaderInfo:
      return nil
    case let .apply(_, form):
      return form.finalized()
    }
  }
}

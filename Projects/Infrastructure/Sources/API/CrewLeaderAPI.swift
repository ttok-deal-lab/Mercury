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
  /// PUT /v1/users/{userId}/crew-leaders (multipart: request JSON + portfolio, profileImage 파일)
  case update(userID: Int, form: MultipartFormData)
  /// GET /v1/crew-leaders/{crewLeaderUserId} (common)
  case publicProfile(leaderUserID: Int)
  /// GET /v1/crew-leaders/{crewLeaderUserId}/schedules (common)
  case leaderSchedules(viewerUserID: Int?, leaderUserID: Int, tab: String, cursor: Int?, size: Int)
}

extension CrewLeaderAPI: BaseAPI {
  var baseURL: String {
    switch self {
    case .myCrewLeaderInfo, .apply, .update:
      return RestAPIDefine.base(.auth)
    case .publicProfile, .leaderSchedules:
      return RestAPIDefine.base(.common)
    }
  }
  
  var domain: String? {
    "v1/"
  }
  
  var path: String {
    switch self {
    case let .myCrewLeaderInfo(userID), let .apply(userID, _), let .update(userID, _):
      return "users/\(userID)/crew-leaders"
    case let .publicProfile(leaderUserID):
      return "crew-leaders/\(leaderUserID)"
    case let .leaderSchedules(_, leaderUserID, _, _, _):
      return "crew-leaders/\(leaderUserID)/schedules"
    }
  }
  
  var method: Networking.HTTPMethod {
    switch self {
    case .myCrewLeaderInfo, .publicProfile, .leaderSchedules:
      return .get
    case .apply:
      return .post
    case .update:
      return .put
    }
  }
  
  var headers: [String: String]? {
    let authorization = MercuryContainer.shared.resolve(SignInInformationReadable.self).accessToken?.value ?? ""
    switch self {
    case .myCrewLeaderInfo, .publicProfile:
      return ["Authorization": authorization]
    case let .apply(_, form), let .update(_, form):
      return ["Authorization": authorization, "Content-Type": form.contentType]
    case let .leaderSchedules(viewerUserID, _, _, _, _):
      var headers = ["Authorization": authorization]
      // common 쪽 크루 조회는 보는 사람을 이 헤더로 구분한다.
      if let viewerUserID {
        headers["X-USER-ID"] = "\(viewerUserID)"
      }
      return headers
    }
  }
  
  var queryParam: [String: Any]? {
    switch self {
    case let .leaderSchedules(_, _, tab, cursor, size):
      var params: [String: Any] = ["tab": tab, "size": size]
      params["cursor"] = cursor
      return params
    case .myCrewLeaderInfo, .apply, .update, .publicProfile:
      return nil
    }
  }
  
  var bodyData: Data? {
    switch self {
    case .myCrewLeaderInfo, .publicProfile, .leaderSchedules:
      return nil
    case let .apply(_, form), let .update(_, form):
      return form.finalized()
    }
  }
}

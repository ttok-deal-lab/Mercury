//
//  CrewSettlementAPI.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

enum CrewSettlementAPI {
  /// GET /v1/users/{userId}/crew-leader/settlements
  case monthly(userID: Int, yearMonth: String?)
}

extension CrewSettlementAPI: BaseAPI {
  var baseURL: String {
    RestAPIDefine.base(.auth)
  }

  var domain: String? {
    "v1/"
  }

  var path: String {
    switch self {
    case let .monthly(userID, _):
      return "users/\(userID)/crew-leader/settlements"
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

  var queryParam: [String: Any]? {
    switch self {
    case let .monthly(_, yearMonth):
      return yearMonth.map { ["yearMonth": $0] }
    }
  }
}

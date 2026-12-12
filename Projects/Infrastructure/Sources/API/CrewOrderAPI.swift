//
//  CrewOrderAPI.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

enum CrewOrderAPI {
  /// GET /v1/users/{userId}/orders
  case list(userID: Int, productType: String?, cursor: Int?, size: Int)
  /// GET /v1/users/{userId}/orders/{orderId}
  case detail(userID: Int, orderID: Int)
  /// POST /v1/users/{userId}/orders/{orderId}/payments
  case preparePayment(userID: Int, orderID: Int, usePoint: Int)
  /// POST /v1/users/{userId}/orders/{orderId}/pay
  case pay(userID: Int, orderID: Int, body: [String: Any]?)
}

extension CrewOrderAPI: BaseAPI {
  var baseURL: String {
    RestAPIDefine.base(.auth)
  }

  var domain: String? {
    "v1/"
  }

  var path: String {
    switch self {
    case let .list(userID, _, _, _):
      return "users/\(userID)/orders"
    case let .detail(userID, orderID):
      return "users/\(userID)/orders/\(orderID)"
    case let .preparePayment(userID, orderID, _):
      return "users/\(userID)/orders/\(orderID)/payments"
    case let .pay(userID, orderID, _):
      return "users/\(userID)/orders/\(orderID)/pay"
    }
  }

  var method: Networking.HTTPMethod {
    switch self {
    case .list, .detail:
      return .get
    case .preparePayment, .pay:
      return .post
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
    case let .preparePayment(_, _, usePoint):
      return ["usePoint": usePoint]
    case let .pay(_, _, body):
      return body
    case .list, .detail:
      return nil
    }
  }

  var queryParam: [String: Any]? {
    switch self {
    case let .list(_, productType, cursor, size):
      var params: [String: Any] = ["size": size]
      params["productType"] = productType
      params["cursor"] = cursor
      return params
    case .detail, .preparePayment, .pay:
      return nil
    }
  }
}

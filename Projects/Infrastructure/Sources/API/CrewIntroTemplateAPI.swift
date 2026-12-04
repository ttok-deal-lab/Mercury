//
//  CrewIntroTemplateAPI.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

enum CrewIntroTemplateAPI {
  /// GET /v1/users/{userId}/crew-leader/intro-templates
  case list(userID: Int)
  /// POST /v1/users/{userId}/crew-leader/intro-templates
  case create(userID: Int, body: [String: Any])
  /// PUT /v1/users/{userId}/crew-leader/intro-templates/{templateId}
  case update(userID: Int, templateID: Int, body: [String: Any])
  /// DELETE /v1/users/{userId}/crew-leader/intro-templates/{templateId}
  case delete(userID: Int, templateID: Int)
  /// POST /v1/users/{userId}/crew-leader/intro-templates/{templateId}/copy
  case copy(userID: Int, templateID: Int)
  /// PUT /v1/users/{userId}/crew-leader/intro-templates/{templateId}/representative
  case setRepresentative(userID: Int, templateID: Int)
  /// GET /v1/users/{userId}/crew-leader/intro-templates/previous-crews
  case previousCrews(userID: Int, cursor: Int?, size: Int)
}

extension CrewIntroTemplateAPI: BaseAPI {
  var baseURL: String {
    RestAPIDefine.base(.auth)
  }

  var domain: String? {
    "v1/"
  }

  var path: String {
    switch self {
    case let .list(userID), let .create(userID, _):
      return "users/\(userID)/crew-leader/intro-templates"
    case let .update(userID, templateID, _), let .delete(userID, templateID):
      return "users/\(userID)/crew-leader/intro-templates/\(templateID)"
    case let .copy(userID, templateID):
      return "users/\(userID)/crew-leader/intro-templates/\(templateID)/copy"
    case let .setRepresentative(userID, templateID):
      return "users/\(userID)/crew-leader/intro-templates/\(templateID)/representative"
    case let .previousCrews(userID, _, _):
      return "users/\(userID)/crew-leader/intro-templates/previous-crews"
    }
  }

  var method: Networking.HTTPMethod {
    switch self {
    case .list, .previousCrews: return .get
    case .create, .copy: return .post
    case .update, .setRepresentative: return .put
    case .delete: return .delete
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
    case let .create(_, body), let .update(_, _, body):
      return body
    case .list, .delete, .copy, .setRepresentative, .previousCrews:
      return nil
    }
  }

  var queryParam: [String: Any]? {
    switch self {
    case let .previousCrews(_, cursor, size):
      var params: [String: Any] = ["size": size]
      params["cursor"] = cursor
      return params
    case .list, .create, .update, .delete, .copy, .setRepresentative:
      return nil
    }
  }
}

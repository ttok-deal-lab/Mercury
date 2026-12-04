//
//  AuthAPI.swift
//  Infrastructure
//
//  Created by 송하민 on 1/12/25.
//

import Foundation

import AppFoundation
import Domain
import Networking

enum AuthAPI {
  case signIn(provider: String, idToken: String)
  case signOut(userID: Int)
  case logout(deviceID: String)
  /// POST /v1/auth/{provider}/reactivate (휴면 해제 후 로그인, C12)
  case reactivate(provider: String, idToken: String)
}

extension AuthAPI: BaseAPI {
  var baseURL: String {
    RestAPIDefine.base(.auth)
  }
  
  var domain: String? {
    switch self {
    case .signIn, .logout, .reactivate:
      return "v1/auth/"
    case .signOut:
      return "v1/users/"
    }
  }
  
  var path: String {
    switch self {
    case let .signIn(providier, _):
      "\(providier)"
    case let .signOut(userID):
      "\(userID)"
    case .logout:
      "logout"
    case let .reactivate(provider, _):
      "\(provider)/reactivate"
    }
    
  }
  
  var method: Networking.HTTPMethod {
    switch self {
    case .signIn, .reactivate:
      return .post
    case .logout:
      return .post
    case .signOut:
      return .delete
    }
  }
  
  var requestBody: [String : Any]? {
    switch self {
    case let .signIn(_, idToken), let .reactivate(_, idToken):
      return [
        "idToken": idToken
      ]
    default: return nil
    }
  }
  
  var additionalHeaders: [String: String]? {
    switch self {
    case .signOut:
      return ["Authorization": MercuryContainer.shared.resolve(SignInInformationReadable.self).accessToken?.value ?? ""]
    case let .logout(deviceID):
      return [
        "Authorization": MercuryContainer.shared.resolve(SignInInformationReadable.self).accessToken?.value ?? "",
        "DEVICE-ID": deviceID
      ]
    default:
      return nil
    }
  }

}

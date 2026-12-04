//
//  CrewReviewAPI.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

enum CrewReviewAPI {
  /// GET /v1/reviews/{crewLeaderUserId} (common)
  case leaderReviews(viewerUserID: Int?, leaderUserID: Int, cursor: Int?, size: Int)
  /// GET /v1/users/{userId}/reviews/{reviewId}
  case myReview(userID: Int, reviewID: Int)
  /// POST /v1/users/{userId}/reviews
  case create(userID: Int, body: [String: Any])
  /// PUT /v1/users/{userId}/reviews/{reviewId}
  case update(userID: Int, reviewID: Int, body: [String: Any])
  /// POST /v1/users/{userId}/crew-leader/reviews/{reviewId}/reply (내용은 쿼리로 보낸다)
  case reply(userID: Int, reviewID: Int, content: String)
}

extension CrewReviewAPI: BaseAPI {
  var baseURL: String {
    switch self {
    case .leaderReviews:
      return RestAPIDefine.base(.common)
    case .myReview, .create, .update, .reply:
      return RestAPIDefine.base(.auth)
    }
  }

  var domain: String? {
    "v1/"
  }

  var path: String {
    switch self {
    case let .leaderReviews(_, leaderUserID, _, _):
      return "reviews/\(leaderUserID)"
    case let .myReview(userID, reviewID), let .update(userID, reviewID, _):
      return "users/\(userID)/reviews/\(reviewID)"
    case let .create(userID, _):
      return "users/\(userID)/reviews"
    case let .reply(userID, reviewID, _):
      return "users/\(userID)/crew-leader/reviews/\(reviewID)/reply"
    }
  }

  var method: Networking.HTTPMethod {
    switch self {
    case .leaderReviews, .myReview:
      return .get
    case .create, .reply:
      return .post
    case .update:
      return .put
    }
  }

  var headers: [String: String]? {
    var headers = [
      "Content-Type": "application/json",
      "Authorization": MercuryContainer.shared.resolve(SignInInformationReadable.self).accessToken?.value ?? ""
    ]
    // common 쪽 조회는 보는 사람을 이 헤더로 구분한다 (내가 차단한 사용자의 리뷰 제외).
    if case let .leaderReviews(viewerUserID, _, _, _) = self, let viewerUserID {
      headers["X-USER-ID"] = "\(viewerUserID)"
    }
    return headers
  }

  var requestBody: [String: Any]? {
    switch self {
    case let .create(_, body), let .update(_, _, body):
      return body
    case .leaderReviews, .myReview, .reply:
      return nil
    }
  }

  var queryParam: [String: Any]? {
    switch self {
    case let .leaderReviews(_, _, cursor, size):
      var params: [String: Any] = ["size": size]
      params["cursor"] = cursor
      return params
    case let .reply(_, _, content):
      return ["content": content]
    case .myReview, .create, .update:
      return nil
    }
  }
}

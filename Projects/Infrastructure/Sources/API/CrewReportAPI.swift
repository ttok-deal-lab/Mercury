//
//  CrewReportAPI.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

enum CrewReportAPI {
  /// GET /v1/schedules/{scheduleId}/reports (common)
  case tab(viewerUserID: Int?, scheduleID: Int)
  /// GET /v1/schedules/{scheduleId}/reports/{reportId} (common)
  case leaderReport(viewerUserID: Int?, scheduleID: Int, reportID: Int)
  /// GET /v1/schedules/{scheduleId}/reports/{reportId}/preview-url (common)
  case previewURL(scheduleID: Int, reportID: Int)
  /// GET /v1/sales/{salesId}/crew-reports (common)
  case bySales(viewerUserID: Int?, salesID: Int)
  /// GET /v1/users/{userId}/crew-reports
  case myMemberReports(userID: Int, cursor: Int?, size: Int)
  /// GET /v1/users/{userId}/crew-reports/leader
  case joinedLeaderReports(userID: Int, cursor: Int?, size: Int)
  /// POST /v1/users/{userId}/schedules/{scheduleId}/reports/crew-member (multipart: file, 나머지는 쿼리)
  case uploadMember(userID: Int, scheduleID: Int, query: [String: Any], form: MultipartFormData)
  /// POST /v1/users/{userId}/schedules/{scheduleId}/reports/crew-leader (multipart: file, 나머지는 쿼리)
  case uploadLeader(userID: Int, scheduleID: Int, query: [String: Any], form: MultipartFormData)
  /// GET /v1/users/{userId}/schedules/{scheduleId}/reports/{reportId}/view-url
  case viewURL(userID: Int, scheduleID: Int, reportID: Int)
  /// GET /v1/users/{userId}/schedules/{scheduleId}/reports/{reportId} (PDF)
  case download(userID: Int, scheduleID: Int, reportID: Int)
  /// POST, DELETE /v1/users/{userId}/schedules/{scheduleId}/reports/{reportId}/like
  case like(userID: Int, scheduleID: Int, reportID: Int, isOn: Bool)
  /// POST /v1/users/{userId}/schedules/{scheduleId}/reports/{reportId}/purchase
  case purchase(userID: Int, scheduleID: Int, reportID: Int)
}

extension CrewReportAPI: BaseAPI {
  var baseURL: String {
    switch self {
    case .tab, .leaderReport, .previewURL, .bySales:
      return RestAPIDefine.base(.common)
    case .myMemberReports, .joinedLeaderReports, .uploadMember, .uploadLeader, .viewURL, .download, .like, .purchase:
      return RestAPIDefine.base(.auth)
    }
  }

  var domain: String? {
    "v1/"
  }

  var path: String {
    switch self {
    case let .tab(_, scheduleID):
      return "schedules/\(scheduleID)/reports"
    case let .leaderReport(_, scheduleID, reportID):
      return "schedules/\(scheduleID)/reports/\(reportID)"
    case let .previewURL(scheduleID, reportID):
      return "schedules/\(scheduleID)/reports/\(reportID)/preview-url"
    case let .bySales(_, salesID):
      return "sales/\(salesID)/crew-reports"
    case let .myMemberReports(userID, _, _):
      return "users/\(userID)/crew-reports"
    case let .joinedLeaderReports(userID, _, _):
      return "users/\(userID)/crew-reports/leader"
    case let .uploadMember(userID, scheduleID, _, _):
      return "users/\(userID)/schedules/\(scheduleID)/reports/crew-member"
    case let .uploadLeader(userID, scheduleID, _, _):
      return "users/\(userID)/schedules/\(scheduleID)/reports/crew-leader"
    case let .viewURL(userID, scheduleID, reportID):
      return "users/\(userID)/schedules/\(scheduleID)/reports/\(reportID)/view-url"
    case let .download(userID, scheduleID, reportID):
      return "users/\(userID)/schedules/\(scheduleID)/reports/\(reportID)"
    case let .like(userID, scheduleID, reportID, _):
      return "users/\(userID)/schedules/\(scheduleID)/reports/\(reportID)/like"
    case let .purchase(userID, scheduleID, reportID):
      return "users/\(userID)/schedules/\(scheduleID)/reports/\(reportID)/purchase"
    }
  }

  var method: Networking.HTTPMethod {
    switch self {
    case .tab, .leaderReport, .previewURL, .bySales, .myMemberReports, .joinedLeaderReports, .viewURL, .download:
      return .get
    case .uploadMember, .uploadLeader, .purchase:
      return .post
    case let .like(_, _, _, isOn):
      return isOn ? .post : .delete
    }
  }

  var headers: [String: String]? {
    var headers = [
      "Authorization": MercuryContainer.shared.resolve(SignInInformationReadable.self).accessToken?.value ?? ""
    ]
    switch self {
    case let .uploadMember(_, _, _, form), let .uploadLeader(_, _, _, form):
      headers["Content-Type"] = form.contentType
    case let .tab(viewerUserID, _), let .leaderReport(viewerUserID, _, _), let .bySales(viewerUserID, _):
      headers["Content-Type"] = "application/json"
      // common 쪽 조회는 보는 사람을 이 헤더로 구분한다 (가격, 구매 여부, 열람 권한).
      if let viewerUserID {
        headers["X-USER-ID"] = "\(viewerUserID)"
      }
    case .previewURL, .myMemberReports, .joinedLeaderReports, .viewURL, .download, .like, .purchase:
      headers["Content-Type"] = "application/json"
    }
    return headers
  }

  var queryParam: [String: Any]? {
    switch self {
    case let .myMemberReports(_, cursor, size), let .joinedLeaderReports(_, cursor, size):
      var params: [String: Any] = ["size": size]
      params["cursor"] = cursor
      return params
    case let .uploadMember(_, _, query, _), let .uploadLeader(_, _, query, _):
      return query
    case .tab, .leaderReport, .previewURL, .bySales, .viewURL, .download, .like, .purchase:
      return nil
    }
  }

  var bodyData: Data? {
    switch self {
    case let .uploadMember(_, _, _, form), let .uploadLeader(_, _, _, form):
      return form.finalized()
    case .tab, .leaderReport, .previewURL, .bySales, .myMemberReports, .joinedLeaderReports, .viewURL, .download, .like, .purchase:
      return nil
    }
  }
}

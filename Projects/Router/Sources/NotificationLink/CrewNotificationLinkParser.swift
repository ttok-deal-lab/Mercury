//
//  CrewNotificationLinkParser.swift
//  Router
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 알림 link 를 한곳에서 읽는다. 서버는 `/crews/12` 처럼 앱 안 경로를 주고, 모르는 경로는 nil 이다.
public enum CrewNotificationLinkParser {
  public static func parse(_ link: String) -> CrewNotificationLinkType? {
    let segments = pathSegments(of: link)
    switch segments.count {
    case 1 where segments[0] == "points":
      return .points
    case 2:
      if segments == ["my-crews", "cancelled"] { return .myCrewCancelled }
      if segments == ["crew-leaders", "me"] { return .myCrewLeader }
      guard segments[0] == "crews", let scheduleID = Int(segments[1]) else { return nil }
      return .crew(scheduleID: scheduleID)
    case 3:
      if segments[0] == "crew-leader", segments[1] == "crews", let scheduleID = Int(segments[2]) {
        return .leaderCrew(scheduleID: scheduleID)
      }
      guard segments[0] == "crews", let scheduleID = Int(segments[1]) else { return nil }
      switch segments[2] {
      case "reports": return .crewReports(scheduleID: scheduleID)
      case "notices": return .crewNotices(scheduleID: scheduleID)
      case "comments": return .crewComments(scheduleID: scheduleID)
      default: return nil
      }
    case 4:
      guard segments[0] == "crews", segments[2] == "reports",
            let scheduleID = Int(segments[1]), let reportID = Int(segments[3]) else { return nil }
      return .crewReport(scheduleID: scheduleID, reportID: reportID)
    default:
      return nil
    }
  }

  /// 쿼리를 떼고 경로만 나눈다. 전체 URL 로 와도 경로 부분만 본다.
  private static func pathSegments(of link: String) -> [String] {
    let path: String
    if link.contains("://"), let url = URL(string: link) {
      path = url.path
    } else {
      path = String(link.split(separator: "?", maxSplits: 1).first ?? "")
    }
    return path.split(separator: "/").map(String.init)
  }
}

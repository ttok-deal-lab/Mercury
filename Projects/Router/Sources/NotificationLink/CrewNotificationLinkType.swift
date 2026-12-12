//
//  CrewNotificationLinkType.swift
//  Router
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 알림의 link 경로가 가리키는 곳 (API 스펙 '알림' 표의 link 열)
public enum CrewNotificationLinkType: Hashable {
  /// /crews/{scheduleId}
  case crew(scheduleID: Int)
  /// /crews/{scheduleId}/reports
  case crewReports(scheduleID: Int)
  /// /crews/{scheduleId}/reports/{reportId}
  case crewReport(scheduleID: Int, reportID: Int)
  /// /crews/{scheduleId}/notices
  case crewNotices(scheduleID: Int)
  /// /crews/{scheduleId}/comments
  case crewComments(scheduleID: Int)
  /// /my-crews/cancelled
  case myCrewCancelled
  /// /points
  case points
  /// /crew-leaders/me
  case myCrewLeader
  /// /crew-leader/crews/{scheduleId}
  case leaderCrew(scheduleID: Int)
}

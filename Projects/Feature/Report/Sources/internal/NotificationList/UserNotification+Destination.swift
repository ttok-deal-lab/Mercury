//
//  UserNotification+Destination.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain
import Router

extension UserNotification {
  /// 누르면 갈 화면. link 는 Router 의 파서가 읽고, 아직 없는 화면은 가장 가까운 화면(크루 상세)으로 보낸다.
  /// '연결 대기' 주석의 화면이 생기면 그 줄만 바꾼다.
  var destination: ReportRoute.Route? {
    guard let link, let parsed = CrewNotificationLinkParser.parse(link) else { return nil }
    switch parsed {
    case .crew(let scheduleID):
      return .crewDetail(scheduleID: scheduleID)
    case .crewReports(let scheduleID):
      // 연결 대기: 크루 상세 보고서 탭 (C5)
      return .crewDetail(scheduleID: scheduleID)
    case .crewReport(let scheduleID, _):
      // 연결 대기: 크루장 보고서 (C7, C7-2, US-016)
      return .crewDetail(scheduleID: scheduleID)
    case .crewNotices(let scheduleID):
      // 연결 대기: 공지 전체 (C3-1, US-008)
      return .crewDetail(scheduleID: scheduleID)
    case .crewComments(let scheduleID):
      // 연결 대기: 댓글 (B1-3, 크루장은 E6-7, US-009)
      return .crewDetail(scheduleID: scheduleID)
    case .myCrewCancelled:
      // 연결 대기: 내 크루 취소/환불 칩 (C2-3, US-013)
      return .myCrew
    case .points:
      return .pointHistory
    case .myCrewLeader:
      // 승인 → 크루장 센터, 반려 → 다시 신청하는 폼 (설정 탭 크루장 센터 분기와 같다)
      switch type {
      case .crewLeaderApproved: return .crewLeaderCenter
      case .crewLeaderRejected: return .crewLeaderApplyDetail
      default: return .crewLeaderApply
      }
    case .leaderCrew(let scheduleID):
      // 연결 대기: 크루장 알림은 모집 관리 (E6-1, US-029)
      return .crewDetail(scheduleID: scheduleID)
    }
  }
}

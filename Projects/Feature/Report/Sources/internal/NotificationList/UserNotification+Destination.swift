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
      return .crewDetailReport(scheduleID: scheduleID)
    case .crewReport(let scheduleID, let reportID):
      // 크루장 보고서 등록 알림(크루원 → C7)과 판매 알림(올린 크루장 → C7-2). 처지는 화면이 가린다.
      return .crewLeaderReport(scheduleID: scheduleID, reportID: reportID)
    case .crewNotices(let scheduleID):
      return .crewNoticeList(scheduleID: scheduleID)
    case .crewComments(let scheduleID):
      return .crewComments(scheduleID: scheduleID, focusesInput: false)
    case .myCrewCancelled:
      // 내 크루의 취소/환불 칩(C2-3)으로 연다.
      return .myCrewCancelRecords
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
      // 크루장 알림(참가 확정, 취소, 성사, 미성사, 임장 D-1)은 모집 관리 (E6-1)
      return .crewManage(scheduleID: scheduleID)
    }
  }
}

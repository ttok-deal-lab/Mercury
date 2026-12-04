//
//  MyCrewCardNavigation.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Router

/// 내 크루 카드(C1, C2)의 이동. 카드를 누르면 상태에 맞는 상세로, 버튼은 그 동작의 화면으로 간다.
enum MyCrewCardNavigation {
  /// 진행 중은 B1-2, C3, 완료는 C5, 취소/환불은 취소된 크루 상세(C2-4)
  static func detailRoute(for item: MyCrewCardItem) -> ReportRoute.Route {
    .crewDetail(scheduleID: item.match.crewScheduleId, isCancelRecord: item.isCancelRecord)
  }

  /// 버튼이 여는 화면. 신청 취소는 확인 팝업(C4-2)이라 nil
  /// - Parameter isInMyCrew: 내 크루 화면 안의 카드. 참가 취소 뒤 내 크루를 새로 열지 않고 돌아와 칩만 바꾼다.
  static func route(for action: CrewCardActionType, item: MyCrewCardItem, isInMyCrew: Bool) -> ReportRoute.Route? {
    let match = item.match
    switch action {
    case .pay:
      return .crewPayment(matchID: match.id, scheduleID: match.crewScheduleId)
    case .cancelJoin:
      return .crewCancelJoin(matchID: match.id, scheduleID: match.crewScheduleId, showsMyCrewAfter: !isInMyCrew)
    case .viewPlace:
      // 성사 상세(C3)의 크루 소개에 모임 장소 지도와 주소 복사가 있다.
      return .crewDetail(scheduleID: match.crewScheduleId)
    case .writeReview, .editReview:
      // 쓴 리뷰가 있으면 수정(C9-1), 없으면 작성(C9)
      if match.isReviewWritten, let reviewID = match.reviewId {
        return .crewReviewEdit(scheduleID: match.crewScheduleId, reviewID: reviewID)
      }
      return .crewReviewWrite(scheduleID: match.crewScheduleId, matchID: match.id)
    case .submitReport:
      // 보고서 제출(C6) 화면이 생기기 전까지는 같은 버튼이 있는 상세(C5)로 보낸다.
      return .crewDetail(scheduleID: match.crewScheduleId)
    case .viewReport, .leaderReport:
      // 카드(참가)에는 보고서 ID 가 없어 크루 상세의 보고서 탭(C5)을 연다. 거기 카드가 보고서 보기(C8-3), 크루장 보고서(C7)로 간다.
      return .crewDetailReport(scheduleID: match.crewScheduleId)
    case .cancelApply:
      return nil
    }
  }
}

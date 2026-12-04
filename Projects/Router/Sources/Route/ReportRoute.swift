//
//  ReportRoute.swift
//  Router
//
//  Created by 최수훈 on 10/8/26.
//

import Foundation

public struct ReportRoute: Hashable {
  public private(set) var route: Route
  
  public init(route: Route) {
    self.route = route
  }
  
  public enum Route: Hashable {
    /// 크루장 신청 페이지
    case crewLeaderApply
    /// 크루장 신청 디테일 페이지
    case crewLeaderApplyDetail
    /// 크루장 신청 완료 페이지
    case crewLeaderApplyComplete
    ///
    case createCrewRoom
    /// 크루장 센터 (D4)
    case crewLeaderCenter
    /// 크루 검색 (A7~A10)
    case crewSearch
    /// 크루 상세 (B1, B1-2)
    case crewDetail(scheduleID: Int)
    /// 댓글 전체 (B1-3, 크루장은 E6-7). focusesInput 이면 들어오자마자 입력 칸에 커서를 둔다.
    case crewComments(scheduleID: Int, focusesInput: Bool)
    /// 크루장 프로필 (B2). opensReviews 면 리뷰 탭(B2-2)으로 연다 (크루장 센터 '받은 리뷰').
    case crewLeaderProfile(leaderUserID: Int, opensReviews: Bool = false)
    /// 크루 상세를 보고서 탭 위치로 연다 (크루장 프로필의 완료된 임장 카드, B2-1)
    case crewDetailReport(scheduleID: Int)
    /// 임장 리뷰 작성 (C9). 참가(match) 하나에 리뷰 하나
    case crewReviewWrite(scheduleID: Int, matchID: Int)
    /// 임장 리뷰 수정 (C9-1). 쓴 값으로 채워 연다
    case crewReviewEdit(scheduleID: Int, reviewID: Int)
  }
  
  public func hash(into hasher: inout Hasher) {
    hasher.combine(route)
  }
}

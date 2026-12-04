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
    /// 크루장 신청 내용 (D2-1, 심사 중)
    case crewLeaderApplication
  }
  
  public func hash(into hasher: inout Hasher) {
    hasher.combine(route)
  }
}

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
    /// 크루 만들기 (E1~E4). scheduleID 가 있으면 작성 중 크루를 이어서 작성한다.
    case crewCreate(scheduleID: Int?)
    /// 크루장 센터 (D4)
    case crewLeaderCenter
    /// 크루 검색 (A7~A10)
    case crewSearch
    /// 크루 상세 (B1, B1-2)
    case crewDetail(scheduleID: Int)
    /// 크루장 신청 내용 (D2-1, 심사 중)
    case crewLeaderApplication
    /// 크루장 프로필 수정 (D7)
    case crewLeaderProfileEdit
    /// 소개 템플릿 관리 (D5)
    case crewIntroTemplates
    /// 소개 템플릿 편집 (D6). nil 이면 새 템플릿
    case crewIntroTemplateEdit(templateID: Int?)
    /// 크루장 정산 내역 (D8)
    case crewLeaderSettlements
    /// 내 크루 (C2-1). US-013 에서 연결
    case myCrew
    /// 포인트 내역 (D0-2)
    case pointHistory
    /// 보고서 구매 내역 (C8-2)
    case reportPurchaseHistory
    /// 알림 (C10)
    case notificationList
    /// 크루장 보고서 등록 (E7). 임장 완료 처리 직후(E6-2), 크루장 센터 임장 완료 크루(D4)에서 연다.
    case crewLeaderReportRegister(scheduleID: Int)
  }
  
  public func hash(into hasher: inout Hasher) {
    hasher.combine(route)
  }
}

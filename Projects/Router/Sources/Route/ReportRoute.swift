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
    /// 크루 상세 (B1, B1-2, C3). isCancelRecord: 내 크루 취소/환불 카드에서 들어온 상세 (C2-4)
    case crewDetail(scheduleID: Int, isCancelRecord: Bool = false)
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
    /// 포인트 내역 (D0-2)
    case pointHistory
    /// 보고서 구매 내역 (C8-2)
    case reportPurchaseHistory
    /// 알림 (C10)
    case notificationList
    /// 크루장 보고서 등록 (E7). 임장 완료 처리 직후(E6-2), 크루장 센터 임장 완료 크루(D4)에서 연다.
    case crewLeaderReportRegister(scheduleID: Int)
    /// 크루장 공지 전체 (C3-1)
    case crewNoticeList(scheduleID: Int)
    /// 참가비 결제 (B4, B4-1). 결제 대기인 참가 신청
    case crewPayment(matchID: Int, scheduleID: Int)
    /// 참가 확정 (B5). 무료 크루는 주문이 없어 orderID 가 nil
    case crewJoinComplete(scheduleID: Int, orderID: Int?)
    /// 참가 취소 (C4-1). showsMyCrewAfter: 취소 뒤 내 크루 취소/환불로 보낼지 (내 크루에서 왔으면 false)
    case crewCancelJoin(matchID: Int, scheduleID: Int, showsMyCrewAfter: Bool)
    /// 내 크루 (C2-1 진행 중부터)
    case myCrew
    /// 내 크루 취소/환불 칩 (C2-3). 참가, 신청을 취소한 뒤 간다.
    case myCrewCancelRecords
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
    /// 크루원 보고서 제출 (C6). 임장 완료 크루원
    case crewReportSubmit(scheduleID: Int)
    /// 모집 관리 (E6-1 모집예정·모집중, E6-2 성사·임장 완료, E6-8 크루 취소·미성사). 크루장 센터 카드(D4), 운영 카드(D3-1),
    /// 크루장 알림, 모집 시작 직후(E4)에서 연다.
    case crewManage(scheduleID: Int)
    /// 크루원 전체 (E6-5)
    case crewManageMembers(scheduleID: Int)
    /// 크루장 공지 작성 (E6-4). noticeID 와 content 를 주면 그 공지를 고친다.
    case crewNoticeWrite(scheduleID: Int, noticeID: Int? = nil, content: String? = nil)
    /// 모집 글 수정 (E6-6). 모집예정은 모든 항목, 모집 중은 임장일·시간·모임 장소·준비사항만
    case crewPostEdit(scheduleID: Int)
    /// 크루장 보고서 (C7 크루원 할인가, C7-1 정가, C7-2 올린 크루장 판매 현황, C8 구매 후). 처지는 화면이 보고서를 받아 가린다.
    case crewLeaderReport(scheduleID: Int, reportID: Int)
    /// 크루원 보고서 보기 (C8-3)
    case crewMemberReport(scheduleID: Int, reportID: Int)
    /// 크루장 보고서 PDF 뷰어. isPreview 면 앞 몇 쪽 미리보기와 구매 버튼(C8-1), 아니면 산 보고서 전체
    case crewReportViewer(scheduleID: Int, reportID: Int, isPreview: Bool)
    /// 크루장 보고서 결제 (B4 화면 재사용). 구매 요청으로 만든 주문을 결제한다.
    case crewReportPayment(scheduleID: Int, reportID: Int, orderID: Int)
    /// 크루장 센터를 '취소' 칩으로 연다 (모집 취소 E6-3 직후, 센터가 바로 아래에 없을 때)
    case crewLeaderCenterCancelled
  }
  
  public func hash(into hasher: inout Hasher) {
    hasher.combine(route)
  }
}

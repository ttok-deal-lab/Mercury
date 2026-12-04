//
//  ReportViewFactory.swift
//  Report
//
//  Created by 최수훈 on 10/8/26.
//

import Foundation
import SwiftUI

import Domain
import Router

/// LocationPicker: 지도에서 위치 선택에 쓰는 지도 뷰 (앱에서는 Map 모듈 구현을 주입)
public struct ReportViewFactory<LocationPicker: LocationPickerMapViewable>: ViewFactory {
  
  private let auctionSearchFilterUsecase: AuctionSearchFilterUsecasable
  private let addressSearchUsecase: AddressSearchUsecasable
  private let crewLeaderUsecase: CrewLeaderUsecasable
  private let crewScheduleUsecase: CrewScheduleUsecasable
  private let localStorageUsecase: LocalStorageUsecasable
  /// 참가, 결제, 공지, 댓글, 보고서, 크루장 운영 등 임장크루 화면의 유스케이스
  private let crewUsecases: ReportCrewUsecases
  
  public init(
    auctionSearchFilterUsecase: AuctionSearchFilterUsecasable,
    addressSearchUsecase: AddressSearchUsecasable,
    crewLeaderUsecase: CrewLeaderUsecasable,
    crewScheduleUsecase: CrewScheduleUsecasable,
    localStorageUsecase: LocalStorageUsecasable,
    crewUsecases: ReportCrewUsecases
  ) {
    self.auctionSearchFilterUsecase = auctionSearchFilterUsecase
    self.addressSearchUsecase = addressSearchUsecase
    self.crewLeaderUsecase = crewLeaderUsecase
    self.crewScheduleUsecase = crewScheduleUsecase
    self.localStorageUsecase = localStorageUsecase
    self.crewUsecases = crewUsecases
  }
  
  public func makeView(_ reportRouter: ReportRoute) -> some View {
    switch reportRouter.route {
    case .crewLeaderApply:
      CrewLeaderApplyView()
    case .crewLeaderApplyDetail:
      CrewLeaderApplyDetailView(crewLeaderUsecase: crewLeaderUsecase, auctionSearchFilterUsecase: auctionSearchFilterUsecase)
    case .crewLeaderApplication:
      CrewLeaderApplicationView(crewLeaderUsecase: crewLeaderUsecase)
    case .crewLeaderProfileEdit:
      CrewLeaderApplyDetailView(
        mode: .edit,
        crewLeaderUsecase: crewLeaderUsecase,
        auctionSearchFilterUsecase: auctionSearchFilterUsecase,
        introTemplateUsecase: crewUsecases.introTemplate
      )
    case .crewIntroTemplates:
      CrewIntroTemplatesView(introTemplateUsecase: crewUsecases.introTemplate)
    case .crewIntroTemplateEdit(let templateID):
      CrewIntroTemplateEditView(templateID: templateID, introTemplateUsecase: crewUsecases.introTemplate)
    case .crewLeaderSettlements:
      CrewLeaderSettlementView(settlementUsecase: crewUsecases.settlement)
    case .crewLeaderApplyComplete:
      CrewLeaderApplyCompleteView()
    case .crewCreate(let scheduleID):
      CrewCreateTargetView<LocationPicker>(
        scheduleID: scheduleID,
        crewUsecases: crewUsecases,
        crewScheduleUsecase: crewScheduleUsecase,
        auctionSearchFilterUsecase: auctionSearchFilterUsecase,
        addressSearchUsecase: addressSearchUsecase
      )
    case .crewLeaderCenter:
      CrewLeaderCenterView(crewLeaderUsecase: crewLeaderUsecase, crewUsecases: crewUsecases)
    case .crewLeaderCenterCancelled:
      CrewLeaderCenterView(crewLeaderUsecase: crewLeaderUsecase, crewUsecases: crewUsecases, initialFilter: .cancelled)
    case .crewDetail(let scheduleID, let isCancelRecord):
      CrewDetailView<LocationPicker>(
        scheduleID: scheduleID,
        isCancelRecord: isCancelRecord,
        crewScheduleUsecase: crewScheduleUsecase,
        crewUsecases: crewUsecases
      )
    case .crewSearch:
      CrewSearchView(
        crewScheduleUsecase: crewScheduleUsecase,
        auctionSearchFilterUsecase: auctionSearchFilterUsecase,
        localStorageUsecase: localStorageUsecase
      )
    case .pointHistory:
      PointHistoryView(pointUsecase: crewUsecases.point)
    case .reportPurchaseHistory:
      ReportPurchaseHistoryView(orderUsecase: crewUsecases.order)
    case .notificationList:
      NotificationListView(notificationUsecase: crewUsecases.notification)
    case .crewLeaderReportRegister(let scheduleID):
      CrewLeaderReportRegisterView(
        scheduleID: scheduleID,
        crewScheduleUsecase: crewScheduleUsecase,
        crewReportUsecase: crewUsecases.report
      )
    case .crewNoticeList(let scheduleID):
      CrewNoticeListView(scheduleID: scheduleID, crewNoticeUsecase: crewUsecases.notice, crewScheduleUsecase: crewScheduleUsecase)
    case .crewPayment(let matchID, let scheduleID):
      CrewPaymentView(
        target: CrewMatchPaymentTarget(
          matchID: matchID,
          scheduleID: scheduleID,
          crewMatchUsecase: crewUsecases.match,
          crewScheduleUsecase: crewScheduleUsecase
        ),
        crewPointUsecase: crewUsecases.point,
        completionRoute: { orderID in .crewJoinComplete(scheduleID: scheduleID, orderID: orderID) }
      )
    case .crewJoinComplete(let scheduleID, let orderID):
      CrewJoinCompleteView(
        scheduleID: scheduleID,
        orderID: orderID,
        crewScheduleUsecase: crewScheduleUsecase,
        crewOrderUsecase: crewUsecases.order
      )
    case .crewCancelJoin(let matchID, let scheduleID, let showsMyCrewAfter):
      CrewCancelJoinView(
        matchID: matchID,
        scheduleID: scheduleID,
        crewMatchUsecase: crewUsecases.match,
        crewScheduleUsecase: crewScheduleUsecase,
        completionRoute: showsMyCrewAfter ? .myCrewCancelRecords : nil
      )
    case .myCrew:
      MyCrewView(initialChip: .inProgress, crewMatchUsecase: crewUsecases.match, crewReportUsecase: crewUsecases.report)
    case .myCrewCancelRecords:
      MyCrewView(initialChip: .cancelled, crewMatchUsecase: crewUsecases.match, crewReportUsecase: crewUsecases.report)
    case .crewComments(let scheduleID, let focusesInput):
      CrewCommentListView(
        scheduleID: scheduleID,
        focusesInput: focusesInput,
        crewScheduleUsecase: crewScheduleUsecase,
        commentUsecase: crewUsecases.comment,
        communityUsecase: crewUsecases.community
      )
    case .crewLeaderProfile(let leaderUserID, let opensReviews):
      CrewLeaderProfileView(
        leaderUserID: leaderUserID,
        opensReviews: opensReviews,
        crewLeaderUsecase: crewLeaderUsecase,
        reviewUsecase: crewUsecases.review
      )
    case .crewDetailReport(let scheduleID):
      CrewDetailView<LocationPicker>(
        scheduleID: scheduleID,
        isCancelRecord: false,
        crewScheduleUsecase: crewScheduleUsecase,
        crewUsecases: crewUsecases,
        initialSection: .report
      )
    case .crewReviewWrite(let scheduleID, let matchID):
      CrewReviewFormView(
        scheduleID: scheduleID,
        mode: .write(matchID: matchID),
        crewScheduleUsecase: crewScheduleUsecase,
        reviewUsecase: crewUsecases.review
      )
    case .crewReviewEdit(let scheduleID, let reviewID):
      CrewReviewFormView(
        scheduleID: scheduleID,
        mode: .edit(reviewID: reviewID),
        crewScheduleUsecase: crewScheduleUsecase,
        reviewUsecase: crewUsecases.review
      )
    case .crewReportSubmit(let scheduleID):
      CrewMemberReportSubmitView(
        scheduleID: scheduleID,
        crewScheduleUsecase: crewScheduleUsecase,
        crewReportUsecase: crewUsecases.report
      )
    case .crewManage(let scheduleID):
      CrewManageView(scheduleID: scheduleID, crewScheduleUsecase: crewScheduleUsecase, crewUsecases: crewUsecases)
    case .crewManageMembers(let scheduleID):
      CrewManageMembersView(scheduleID: scheduleID, operationUsecase: crewUsecases.operation)
    case .crewNoticeWrite(let scheduleID, let noticeID, let content):
      CrewNoticeWriteView(scheduleID: scheduleID, noticeID: noticeID, content: content, noticeUsecase: crewUsecases.notice)
    case .crewPostEdit(let scheduleID):
      CrewPostEditView<LocationPicker>(
        scheduleID: scheduleID,
        crewScheduleUsecase: crewScheduleUsecase,
        operationUsecase: crewUsecases.operation,
        auctionSearchFilterUsecase: auctionSearchFilterUsecase,
        addressSearchUsecase: addressSearchUsecase
      )
    case .crewLeaderReport(let scheduleID, let reportID):
      CrewLeaderReportView(scheduleID: scheduleID, reportID: reportID, crewReportUsecase: crewUsecases.report)
    case .crewMemberReport(let scheduleID, let reportID):
      CrewMemberReportView(scheduleID: scheduleID, reportID: reportID, crewReportUsecase: crewUsecases.report)
    case .crewReportViewer(let scheduleID, let reportID, let isPreview):
      CrewReportViewerView(scheduleID: scheduleID, reportID: reportID, isPreview: isPreview, crewReportUsecase: crewUsecases.report)
    case .crewReportPayment(let scheduleID, let reportID, let orderID):
      CrewPaymentView(
        target: CrewReportPaymentTarget(
          scheduleID: scheduleID,
          reportID: reportID,
          orderID: orderID,
          crewOrderUsecase: crewUsecases.order,
          crewReportUsecase: crewUsecases.report
        ),
        crewPointUsecase: crewUsecases.point,
        // 결제 화면만 닫으면 아래 크루장 보고서 화면이 다시 받아 구매 후(C8)로 바뀐다. 같은 화면을 또 쌓지 않는다.
        completionRoute: { _ in nil }
      )
    }
  }
}

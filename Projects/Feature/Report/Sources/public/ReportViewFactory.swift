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
      CrewLeaderApplyDetailView(crewLeaderUsecase: crewLeaderUsecase)
    case .crewLeaderApplyComplete:
      CrewLeaderApplyCompleteView()
    case .createCrewRoom:
      CreateCrewFormView<LocationPicker>(
        auctionSearchFilterUsecase: auctionSearchFilterUsecase,
        addressSearchUsecase: addressSearchUsecase,
        crewScheduleUsecase: crewScheduleUsecase
      )
    case .crewLeaderCenter:
      CrewLeaderCenterView(crewLeaderUsecase: crewLeaderUsecase, crewScheduleUsecase: crewScheduleUsecase)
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
    case .crewNoticeList(let scheduleID):
      CrewNoticeListView(scheduleID: scheduleID, crewNoticeUsecase: crewUsecases.notice)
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
      MyCrewView(initialChip: .inProgress, crewMatchUsecase: crewUsecases.match)
    case .myCrewCancelRecords:
      MyCrewView(initialChip: .cancelled, crewMatchUsecase: crewUsecases.match)
    }
  }
}

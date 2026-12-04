//
//  AppRouteFactory.swift
//  MercuryApp
//
//  Created by 송하민 on 12/29/24.
//

import SwiftUI
import Combine

import Router
import AuctionHome
import AuctionDetail
import Onboard
import Domain
import Infrastructure
import MyPage
import Setting
import Search
import Report

import PulseUI

struct RootViewFactory: ViewFactory {
  
  @ViewBuilder
  func makeView(
    _ route: FeatureRoute
  ) -> some View {
    switch route {
    case .onboard(let signInStep):
      OnboardingFactory(
        serviceSignInUsecasable: ServiceSignInUsecase(repository: ServiceSignInRepository()),
        locationUsecasable: LocationUsecase()
      )
      .makeView(signInStep)
    case .auctionDetail(let auctionStep):
      AuctionDetailViewFactory<MapViewWrapperView, AuctionRelatedCrewSectionWrapperView>(
        auctionDetailUsecase: AuctionDetailUsecase(auctionDetailRepositorable: AuctionDetailRepository()),
        auctionInterestUsecase: AuctionInterestUsecase(repository: AuctionInterestRepository())
      )
      .makeView(auctionStep)
    case .networkConsole:
      ConsoleView()
    case .setting(let settingStep):
      SettingViewFactory(
        settingUsecase: SettingUsecase(repository: SettingRepository()),
        crewCommunityUsecase: CrewCommunityUsecase(repository: CrewCommunityRepository())
      )
      .makeView(settingStep)
      
    case .terms(let termsRoute):
      TermsViewFactory()
        .makeView(termsRoute)
    case .recentViewList(let myPageStep):
      RecentSalesViewFactory(
        recentViewListUsecase: RecentSalesUsecase(
          repository: RecentSalesRepository(),
          localStorageUseCase: LocalStorageUsecase(repository: UserDefaultsStoreRepository())
        ),
        auctionInterestUsecase: AuctionInterestUsecase(
          repository: AuctionInterestRepository()
        )
      )
      .makeView(myPageStep)
    case .notification:
      NotificationView()
      
    case .search(let searchStep):
      SearchViewFactory(
        auctionSalesListUsecase: AuctionSalesListUsecase(repository: AuctionSalesListRepository()),
        auctionSearchFilterUsecase: AuctionSearchFilterUsecase(repository: AuctionSearchFilterRepository()),
        localStoargeUsecase: LocalStorageUsecase(repository: UserDefaultsStoreRepository())
      )
      .makeView(searchStep)
    case .report(let reportStep):
      ReportViewFactory<LocationPickerMapWrapperView>(
        auctionSearchFilterUsecase: AuctionSearchFilterUsecase(repository: AuctionSearchFilterRepository()),
        addressSearchUsecase: AddressSearchUsecase(repository: AddressSearchRepository()),
        crewLeaderUsecase: CrewLeaderUsecase(repository: CrewLeaderRepository()),
        crewScheduleUsecase: CrewScheduleUsecase(repository: CrewScheduleRepository()),
        localStorageUsecase: LocalStorageUsecase(repository: UserDefaultsStoreRepository()),
        crewUsecases: .live()
      )
        .makeView(reportStep)
    case .myPage(let myPageRoute):
      MyPageViewFactory(
        mypageUsecase: MyPageUsecase(
          repository: MyPageRepository(),
          mailManager: MailManager()
        )
      )
      .makeView(myPageRoute)
    }
  }
}

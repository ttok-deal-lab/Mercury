//
//  MyPageView.swift
//  Profile
//
//  Created by 송하민 on 8/3/24.
//

import SwiftUI
import Combine

import AppFoundation
import Router
import UIComponent
import Domain

enum MyPageItemType: CaseIterable {
  case recentlySales
  case myCrew
  case reportSalesHistory
  case crewLeaderCenter
  case chat
  
  var title: String {
    switch self {
    case .recentlySales: L10n.settingRecentViewSales
    case .myCrew: L10n.settingMyCrew
    case .reportSalesHistory: L10n.settingReportSalesHistory
    case .crewLeaderCenter: L10n.settingCrewLeaderCenter
    case .chat: L10n.settingChat
    }
  }
  
  var icon: Image {
    switch self {
    case .recentlySales:
      Asset.Images.home.image
    case .reportSalesHistory:
      Asset.Images.gnbReport.image
    case .myCrew:
      Asset.Images.gnbMypage.image
    case .crewLeaderCenter:
      Asset.Images.certified.image
    case .chat:
      Asset.Images.chat.image
      
    }
  }
}

public struct MyPageView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: MyPageModelData
  @State private var error: Error?
  @State private var hasFetched = false
  @Inject private var accessTokenManager: AccessTokenManagable
  private var items: [MyPageItemType] = [
    .recentlySales,
    .myCrew,
    .reportSalesHistory,
    .crewLeaderCenter,
    .chat
  ]
  
  public init(userProfileUsecase: MyPageUsecasable) {
    self.modelData = MyPageModelData(mypageUsecase: userProfileUsecase)
  }
  
  public var body: some View {
    VStack(spacing: 0) {
      MercuryNavigationBar(
        rightButtons: {
          Button {
            coordinator.push(.setting(SettingRoute(route: .settingList)))
          } label: {
            Asset.Images.settingBlack.image
              .padding(.vertical, 16)
          }
        })
      
      UserProfileView(modelData: $modelData)
        .padding(.bottom, 20)
      Divider()
      ForEach (items, id:\.self) { item in
        MercuryMenuItemView(
          item: item.title,
          icon: item.icon,
          left: .iconLabel,
          rightView: {
            Asset.Images.arrowRightNoShaftGray.image
          }
        ) {
          onTapItem(item: item)
        }
      }
      Spacer()
      
    } //: VStack
    .alert(error: $error)
    .task {
      if hasFetched { return }
      hasFetched = true
      do {
        try await modelData.fetchProfile()
      } catch {
        self.error = error
      }
    }
  }
  
  private func onTapItem(item: MyPageItemType) {
    switch item {
    case .recentlySales:
      coordinator.push(.recentViewList(RecentViewRoute(route: .recentViewedList)))
    case .chat:
      Task {
        await  self.modelData.openMail()
      }
    case .crewLeaderCenter:
      coordinator.push(.report(ReportRoute(route: .crewLeaderCenter)))
    case .myCrew, .reportSalesHistory:
      // 내 크루(C2) · 보고서 구매 내역(C8-2) 화면이 아직 없다.
      break
    }
  }
}

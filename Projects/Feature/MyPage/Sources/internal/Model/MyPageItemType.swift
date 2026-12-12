//
//  MyPageItemType.swift
//  MyPage
//
//  Created by 송하민 on 8/3/24.
//

import SwiftUI

import UIComponent

/// 설정 탭(D0) 메뉴. 순서가 곧 화면의 행 순서다.
enum MyPageItemType: CaseIterable {
  case recentlySales
  case myCrew
  case reportPurchaseHistory
  case pointHistory
  case crewLeaderCenter
  case chat

  var title: String {
    switch self {
    case .recentlySales: L10n.settingRecentViewSales
    case .myCrew: L10n.settingMyCrew
    case .reportPurchaseHistory: L10n.settingReportSalesHistory
    case .pointHistory: L10n.crewMypagePointHistory
    case .crewLeaderCenter: L10n.settingCrewLeaderCenter
    case .chat: L10n.settingChat
    }
  }

  /// 메뉴 아이콘은 기존 앱 에셋을 쓴다 (기능정의서 진입점). 포인트 아이콘만 에셋이 없어 시스템 기호로 그린다.
  @ViewBuilder
  var icon: some View {
    switch self {
    case .recentlySales:
      Asset.Images.home.image.resizable().scaledToFit()
    case .myCrew:
      Asset.Images.gnbMypage.image.resizable().scaledToFit()
    case .reportPurchaseHistory:
      Asset.Images.gnbReport.image.resizable().scaledToFit()
    case .pointHistory:
      Image(systemName: "p.circle")
        .resizable()
        .scaledToFit()
        .padding(1)
        .foregroundStyle(Asset.Colors.primary.color)
    case .crewLeaderCenter:
      Asset.Images.certified.image.resizable().scaledToFit()
    case .chat:
      Asset.Images.chat.image.resizable().scaledToFit()
    }
  }
}

//
//  SettingViewFactory.swift
//  Onboard
//
//  Created by 최수훈 on 11/1/25.
//

import Foundation
import SwiftUI
import Combine

import Domain
import Router


public struct SettingViewFactory: ViewFactory {

  // MARK: - private properties
  private let settingUsecase: SettingUsecasable
  /// 차단한 사용자 목록, 차단 해제 (B1-7)
  private let crewCommunityUsecase: CrewCommunityUsecasable

  public init(
    settingUsecase: SettingUsecasable,
    crewCommunityUsecase: CrewCommunityUsecasable
  ) {
    self.settingUsecase = settingUsecase
    self.crewCommunityUsecase = crewCommunityUsecase
  }

  public func makeView(_ settingRouter: SettingRoute) -> some View {
    switch settingRouter.route {
    case .settingList:
      SettingView(settingUsecase: settingUsecase)
    case .version:
      EmptyView()
    case .signOut:
      SignOutView(settingUsecase: settingUsecase)
    case .license:
      OpenLicenseView()
    case .blockedUsers:
      BlockedUserListView(crewCommunityUsecase: crewCommunityUsecase)
    }
  }
}

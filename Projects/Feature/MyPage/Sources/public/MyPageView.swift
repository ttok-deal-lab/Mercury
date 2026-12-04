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

/// 설정 탭 (D0). 프로필과 닉네임 변경 진입, 임장크루 메뉴(참여 중, 보유 포인트, 운영 중 건수)
public struct MyPageView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: MyPageModelData
  @State private var error: Error?
  /// 크루장 센터를 눌러 갈 곳을 정하는 동안 연타를 막는다.
  @State private var isRoutingCrewLeader = false

  public init(
    userProfileUsecase: MyPageUsecasable,
    crewMatchUsecase: CrewMatchUsecasable,
    crewOperationUsecase: CrewOperationUsecasable,
    crewPointUsecase: CrewPointUsecasable,
    crewLeaderUsecase: CrewLeaderUsecasable
  ) {
    self.modelData = MyPageModelData(
      mypageUsecase: userProfileUsecase,
      crewMatchUsecase: crewMatchUsecase,
      crewOperationUsecase: crewOperationUsecase,
      crewPointUsecase: crewPointUsecase,
      crewLeaderUsecase: crewLeaderUsecase
    )
  }

  public var body: some View {
    VStack(spacing: 0) {
      MercuryNavigationBar(
        rightButtons: {
          Button {
            coordinator.push(.setting(SettingRoute(route: .settingList)))
          } label: {
            Asset.Images.settingBlack.image
          }
        })

      ScrollView {
        VStack(spacing: 0) {
          UserProfileView(profile: modelData.userProfile) {
            guard let profile = modelData.userProfile else { return }
            coordinator.push(.myPage(MyPageRoute(route: .nicknameEdit(nickname: profile.displayName))))
          }

          Asset.Colors.neutralWeak.color
            .frame(height: 10)

          ForEach(MyPageItemType.allCases, id: \.self) { item in
            MyPageMenuRowView(item: item, trailingText: trailingText(for: item)) {
              onTapItem(item: item)
            }
          }
        }
      }
      .scrollBounceBehavior(.basedOnSize)
    } //: VStack
    .background(.white)
    .alert(error: $error)
    .task {
      do {
        try await modelData.load()
      } catch {
        self.error = error.toMercuryError() ?? MercuryError(.unknown)
      }
    }
  }

  /// 행 오른쪽의 지금 상태. 못 받은 값과 크루장이 아닐 때의 운영 건수는 비운다.
  private func trailingText(for item: MyPageItemType) -> String? {
    switch item {
    case .myCrew:
      modelData.inProgressCount.map { L10n.crewMypageJoinedCount("\($0)") }
    case .pointHistory:
      modelData.pointBalance.map { L10n.crewFormatPoint(Self.decimal($0)) }
    case .crewLeaderCenter:
      modelData.operatingCount.map { L10n.crewMypageOperatingCount("\($0)") }
    case .recentlySales, .reportPurchaseHistory, .chat:
      nil
    }
  }

  private func onTapItem(item: MyPageItemType) {
    switch item {
    case .recentlySales:
      coordinator.push(.recentViewList(RecentViewRoute(route: .recentViewedList)))
    case .myCrew:
      coordinator.push(.report(ReportRoute(route: .myCrew)))
    case .reportPurchaseHistory:
      coordinator.push(.report(ReportRoute(route: .reportPurchaseHistory)))
    case .pointHistory:
      coordinator.push(.report(ReportRoute(route: .pointHistory)))
    case .crewLeaderCenter:
      routeCrewLeaderCenter()
    case .chat:
      Task {
        await self.modelData.openMail()
      }
    }
  }

  private func routeCrewLeaderCenter() {
    guard !isRoutingCrewLeader else { return }
    isRoutingCrewLeader = true
    Task {
      defer { isRoutingCrewLeader = false }
      do {
        let route = try await modelData.crewLeaderCenterRoute()
        coordinator.push(.report(ReportRoute(route: route)))
      } catch {
        self.error = error.toMercuryError() ?? MercuryError(.unknown)
      }
    }
  }

  private static let decimalFormatter: NumberFormatter = {
    let formatter = NumberFormatter()
    formatter.numberStyle = .decimal
    return formatter
  }()

  /// 예) 1,000
  private static func decimal(_ value: Int) -> String {
    decimalFormatter.string(from: NSNumber(value: value)) ?? "\(value)"
  }
}

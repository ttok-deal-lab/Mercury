//
//  ReportView.swift
//  Report
//
//  Created by 송하민 on 4/13/25.
//

import Foundation
import SwiftUI
import Combine

import AppFoundation
import Domain
import UIComponent
import Router

public struct ReportView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: ReportModelData
  /// 알림 아이콘의 미확인 표시. 탭에 들어올 때마다 다시 센다.
  @State private var hasUnreadNotification = false
  private let notificationUsecase: UserNotificationUsecasable?
  /// 위쪽 '참여 중인 크루' (C1)
  @State private var memberSummary: MyCrewSummaryModelData
  /// 크루장·크루원 칩에서 마지막에 고른 쪽 (D3-1)
  @AppStorage("reportTabRole") private var roleRawValue = ReportTabRoleType.leader.rawValue

  public init(
    crewLeaderUsecase: CrewLeaderUsecasable,
    crewScheduleUsecase: CrewScheduleUsecasable,
    auctionSearchFilterUsecase: AuctionSearchFilterUsecasable,
    crewUsecases: ReportCrewUsecases
  ) {
    self.modelData = ReportModelData(
      crewLeaderUsecase: crewLeaderUsecase,
      crewScheduleUsecase: crewScheduleUsecase,
      auctionSearchFilterUsecase: auctionSearchFilterUsecase,
      crewOperationUsecase: crewUsecases.operation
    )
    // 알림 미확인 수는 크루 유스케이스 묶음의 알림으로 센다.
    self.notificationUsecase = crewUsecases.notification
    self._memberSummary = State(initialValue: MyCrewSummaryModelData(crewMatchUsecase: crewUsecases.match))
  }

  public var body: some View {
    VStack(spacing: .zero) {
      MercuryNavigationBar(L10n.reportTitle, titleFont: .titleLargeBold, rightButtons: {
        HStack(spacing: 16) {
          Button {
            coordinator.push(.report(ReportRoute(route: .crewSearch)))
          } label: {
            navigationIcon(Asset.Images.search.image)
          }
          // 알림 (C10). 확인하지 않은 알림이 있으면 아이콘 오른쪽 위에 점을 찍는다.
          Button {
            coordinator.push(.report(ReportRoute(route: .notificationList)))
          } label: {
            navigationIcon(Asset.Images.notification.image)
              .overlay(alignment: .topTrailing) {
                if hasUnreadNotification {
                  // 알림 목록의 미확인 점과 같은 색
                  Circle()
                    .fill(Asset.Colors.primary.color)
                    .frame(width: 6, height: 6)
                }
              }
          }
          .accessibilityLabel(L10n.settingNoti)
          .task {
            guard let notificationUsecase else { return }
            hasUnreadNotification = ((try? await notificationUsecase.fetchUnreadCount()) ?? 0) > 0
          }
        }
      })
      .padding(.leading, 20)

      ScrollView(.vertical) {
        // 스크롤해도 필터와 정렬은 위에 남는다 (A2).
        LazyVStack(spacing: .zero, pinnedViews: [.sectionHeaders]) {
          // 크루장으로 운영 중인 크루와 크루원으로 참여 중인 크루가 모두 있으면 칩으로 하나만 보인다 (D3-1).
          if hasBothRoles {
            roleChips()
          }

          // 참여 중인 크루 (C1). 크루장 배너 블록과 떨어뜨려 둔다.
          if showsMemberSection {
            MyCrewSummarySectionView(modelData: memberSummary)
          }

          #if DEBUG
          ReportDebugPanelView(crewLeaderStatus: $modelData.crewLeaderStatus)
          #endif

          if let summary = modelData.operatingSummary, showsLeaderSection {
            ReportLeaderOperatingSectionView(
              summary: summary,
              onCenter: { coordinator.push(.report(ReportRoute(route: .crewLeaderCenter))) },
              // 모집 관리(E6) 화면이 생기면 그쪽으로 보낸다. 지금은 크루장이 보는 상세로.
              onSelect: { coordinator.push(.report(ReportRoute(route: .crewDetail(scheduleID: $0.id)))) }
            )

            Rectangle()
              .fill(Asset.Colors.neutralWeak.color)
              .frame(height: 10)
          } else if modelData.operatingSummary == nil, modelData.bannerType.isVisible {
            ReportCrewApplyBannerView(bannerType: modelData.bannerType) {
              guard let route = modelData.bannerType.destination else { return }
              coordinator.push(.report(ReportRoute(route: route)))
            }

            Rectangle()
              .fill(Asset.Colors.neutralWeak.color)
              .frame(height: 10)
          }

          // 카드가 LazyVStack 의 직접 자식이어야 보일 때만 만들어져 다음 페이지를 필요할 때 받는다.
          Section {
            if modelData.isEmpty {
              Text(L10n.reportCrewEmpty)
                .fonts(.bodySmallMedium)
                .foregroundStyle(Asset.Colors.neutralSubtle.color)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 40)
            }

            ForEach(modelData.crewList) { item in
              Button {
                coordinator.push(.report(ReportRoute(route: .crewDetail(scheduleID: item.id))))
              } label: {
                ReportCrewItemView(item: item)
              }
              .padding(.horizontal, 20)
              .padding(.bottom, 12)
              .task {
                await modelData.loadNextPageIfNeeded(currentItem: item)
              }
            }
          } header: {
            CrewFilterHeaderView(filter: modelData.filter, title: modelData.listTitle, totalCount: modelData.totalCount)
          }
        }
      }
      .refreshable {
        await modelData.refresh()
      }
    }
    .background(Asset.Colors.neutralWhite.color)
    .loading(modelData.isLoading)
    .alert(error: $modelData.error)
    .crewFilterSheets(modelData.filter)
    // 크루 만들기, 신청 후 돌아왔을 때 배너 상태와 목록을 다시 받도록 화면이 보일 때마다 불러온다.
    .task {
      // 참여 중인 크루는 섹션이 숨어 있어도(크루장 칩) 칩을 정하려고 함께 받는다.
      async let leader: Void = modelData.onAppear()
      async let member: Void = memberSummary.load()
      _ = await (leader, member)
    }
  }

  // MARK: - private method

  private var selectedRole: ReportTabRoleType {
    ReportTabRoleType(rawValue: roleRawValue) ?? .leader
  }

  private var hasMemberCrews: Bool {
    memberSummary.firstItem != nil
  }

  private var hasBothRoles: Bool {
    modelData.operatingSummary != nil && hasMemberCrews
  }

  private var showsMemberSection: Bool {
    hasMemberCrews && (!hasBothRoles || selectedRole == .member)
  }

  private var showsLeaderSection: Bool {
    !hasBothRoles || selectedRole == .leader
  }

  /// 크루장 · 크루원 칩 (고른 칩은 검정 바탕)
  private func roleChips() -> some View {
    HStack(spacing: 6) {
      ForEach(ReportTabRoleType.allCases, id: \.self) { role in
        ReportCrewFilterChipView(
          title: role.title,
          isSelected: selectedRole == role,
          showsChevron: false,
          titleFont: .bodyMiniRegular
        ) {
          roleRawValue = role.rawValue
        }
      }
      Spacer(minLength: 0)
    }
    .padding(.horizontal, 20)
    .padding(.top, 12)
  }

  private func navigationIcon(_ image: Image) -> some View {
    image
      .resizable()
      .frame(width: 28, height: 28)
  }
}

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
  }

  public var body: some View {
    VStack(spacing: .zero) {
      // 알림(C10) 화면은 아직 없어 버튼 자리만 둔다.
      MercuryNavigationBar(L10n.reportTitle, titleFont: .titleLargeBold, rightButtons: {
        HStack(spacing: 16) {
          Button {
            coordinator.push(.report(ReportRoute(route: .crewSearch)))
          } label: {
            navigationIcon(Asset.Images.search.image)
          }
          navigationIcon(Asset.Images.notification.image)
        }
      })
      .padding(.leading, 20)

      ScrollView(.vertical) {
        // 스크롤해도 필터와 정렬은 위에 남는다 (A2).
        LazyVStack(spacing: .zero, pinnedViews: [.sectionHeaders]) {
          #if DEBUG
          ReportDebugPanelView(crewLeaderStatus: $modelData.crewLeaderStatus)
          #endif

          if let summary = modelData.operatingSummary {
            ReportLeaderOperatingSectionView(
              summary: summary,
              onCenter: { coordinator.push(.report(ReportRoute(route: .crewLeaderCenter))) },
              // 모집 관리(E6) 화면이 생기면 그쪽으로 보낸다. 지금은 크루장이 보는 상세로.
              onSelect: { coordinator.push(.report(ReportRoute(route: .crewDetail(scheduleID: $0.id)))) }
            )

            Rectangle()
              .fill(Asset.Colors.neutralWeak.color)
              .frame(height: 10)
          } else if modelData.bannerType.isVisible {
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
      await modelData.onAppear()
    }
  }

  // MARK: - private method

  private func navigationIcon(_ image: Image) -> some View {
    image
      .resizable()
      .frame(width: 28, height: 28)
  }
}

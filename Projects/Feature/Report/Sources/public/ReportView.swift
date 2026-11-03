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
  @State private var isSortSheetPresented = false
  @State private var isRegionSheetPresented = false
  @State private var isFeeSheetPresented = false
  @State private var isVisitDateSheetPresented = false

  public init(
    crewLeaderUsecase: CrewLeaderUsecasable,
    crewScheduleUsecase: CrewScheduleUsecasable,
    auctionSearchFilterUsecase: AuctionSearchFilterUsecasable
  ) {
    self.modelData = ReportModelData(
      crewLeaderUsecase: crewLeaderUsecase,
      crewScheduleUsecase: crewScheduleUsecase,
      auctionSearchFilterUsecase: auctionSearchFilterUsecase
    )
  }

  public var body: some View {
    VStack(spacing: .zero) {
      // 검색(A7) · 알림 화면은 아직 없어 버튼 자리만 둔다.
      MercuryNavigationBar(L10n.reportTitle, titleFont: .titleLargeBold, rightButtons: {
        HStack(spacing: 16) {
          navigationIcon(Asset.Images.search.image)
          navigationIcon(Asset.Images.notification.image)
        }
      })
      .padding(.leading, 20)

      ScrollView(.vertical) {
        VStack(spacing: .zero) {
          #if DEBUG
          ReportDebugPanelView(crewLeaderStatus: $modelData.crewLeaderStatus)
          #endif

          ReportCrewApplyBannerView(bannerType: modelData.bannerType) {
            guard let route = modelData.bannerType.destination else { return }
            coordinator.push(.report(ReportRoute(route: route)))
          }

          Rectangle()
            .fill(Asset.Colors.neutralWeak.color)
            .frame(height: 10)

          crewSection()
        }
      }
    }
    .background(Asset.Colors.neutralWhite.color)
    .loading(modelData.isLoading)
    .alert(error: $modelData.error)
    // 크루 만들기 · 신청 후 돌아왔을 때 배너 상태와 목록을 다시 받도록 화면이 보일 때마다 불러온다.
    .task {
      await modelData.onAppear()
    }
    .sheet(isPresented: $isSortSheetPresented) {
      ReportCrewSortSheetView(selectedSort: modelData.selectedSort) { sort in
        isSortSheetPresented = false
        Task { await modelData.selectSort(sort) }
      }
    }
    .sheet(isPresented: $isRegionSheetPresented) {
      ReportCrewRegionSheetView(
        regions: modelData.regions.map(\.selectItem),
        focusedRegionID: modelData.focusedRegionID,
        selections: modelData.regionDraft,
        applyTitle: modelData.applyTitle,
        onFocusRegion: { modelData.focusRegion(id: $0) },
        onToggle: { modelData.toggleRegion($0) },
        onReset: { modelData.resetRegionDraft() },
        onApply: {
          isRegionSheetPresented = false
          Task { await modelData.applyRegion() }
        }
      )
    }
    .sheet(isPresented: $isFeeSheetPresented) {
      ReportCrewFeeSheetView(initialRange: modelData.feeRange, applyTitle: modelData.applyTitle) { range in
        isFeeSheetPresented = false
        Task { await modelData.applyFee(range) }
      }
    }
    .sheet(isPresented: $isVisitDateSheetPresented) {
      ReportCrewVisitDateSheetView(
        initialRange: modelData.visitDateRange,
        calendar: modelData.calendar,
        applyTitle: modelData.applyTitle
      ) { range in
        isVisitDateSheetPresented = false
        Task { await modelData.applyVisitDate(range) }
      }
    }
  }

  // MARK: - private method

  private func navigationIcon(_ image: Image) -> some View {
    image
      .resizable()
      .frame(width: 28, height: 28)
  }

  private func crewSection() -> some View {
    VStack(alignment: .leading, spacing: .zero) {
      ReportCrewFilterBarView(
        isUpcomingIncluded: modelData.isUpcomingIncluded,
        regionTitle: modelData.regionChipTitle,
        feeTitle: modelData.feeChipTitle,
        visitDateTitle: modelData.visitDateChipTitle,
        onTapUpcoming: { modelData.toggleUpcoming() },
        onTapRegion: {
          modelData.beginRegionEdit()
          isRegionSheetPresented = true
        },
        onTapFee: { isFeeSheetPresented = true },
        onTapVisitDate: { isVisitDateSheetPresented = true }
      )

      listHeader()

      VStack(alignment: .leading, spacing: 12) {
        if modelData.isEmpty {
          Text(L10n.reportCrewEmpty)
            .fonts(.bodySmallMedium)
            .foregroundStyle(Asset.Colors.neutralSubtle.color)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 40)
        }

        LazyVStack(spacing: 12) {
          ForEach(modelData.displayedCrewList) { item in
            ReportCrewItemView(item: item)
              .task {
                await modelData.loadNextPageIfNeeded(currentItem: item)
              }
          }
        }
      }
      .padding(.horizontal, 20)
    }
    .padding(.bottom, 16)
    .frame(maxWidth: .infinity, alignment: .leading)
  }

  /// 홈 정렬 줄(AuctionSortView) 과 같은 스타일. 예) 모집중 128 (건수는 진하게, 모르면 생략)
  private func listHeader() -> some View {
    HStack(spacing: 4) {
      Text(modelData.listTitle)
        .fonts(.bodyMicroMedium)
        .foregroundStyle(Asset.Colors.neutral.color)

      if let totalCount = modelData.totalCount {
        Text("\(totalCount)")
          .fonts(.bodyMicroBold)
          .foregroundStyle(Asset.Colors.neutral.color)
      }

      Spacer()

      Button {
        isSortSheetPresented = true
      } label: {
        HStack(spacing: 2) {
          Text(modelData.selectedSort.title)
            .foregroundStyle(Asset.Colors.neutral.color)
            .fonts(.bodyMiniMedium)

          Asset.Images.updown.image
            .resizable()
            .frame(width: 16, height: 16)
        }
      }
    }
    .padding(.horizontal, 20)
    .padding(.vertical, 12)
  }
}

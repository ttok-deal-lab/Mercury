//
//  CrewLeaderCenterView.swift
//  Report
//
//  Created by 최수훈 on 11/2/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 크루장 센터 (v3 D4)
struct CrewLeaderCenterView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewLeaderCenterModelData

  init(crewLeaderUsecase: CrewLeaderUsecasable, crewScheduleUsecase: CrewScheduleUsecasable) {
    self.modelData = CrewLeaderCenterModelData(
      crewLeaderUsecase: crewLeaderUsecase,
      crewScheduleUsecase: crewScheduleUsecase
    )
  }

  var body: some View {
    VStack(spacing: .zero) {
      MercuryNavigationBar(L10n.reportLeaderCenterTitle, titleFont: .bodyLargeBold) {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }

      ScrollView(.vertical) {
        VStack(spacing: .zero) {
          #if DEBUG
          ReportDebugPanelView()
          #endif

          // 크루장 프로필(B2) · 프로필 수정(D7) 화면이 아직 없어 버튼만 둔다.
          CrewLeaderCenterProfileView(
            name: modelData.leaderName,
            ratingText: modelData.ratingText,
            reviewCount: modelData.reviewCount,
            activeCount: modelData.activeCount,
            onEditProfile: { }
          )

          divider()

          // 소개 템플릿(D5) · 정산 내역(D8) · 받은 리뷰(B2-2) 화면이 아직 없다.
          VStack(spacing: .zero) {
            CrewLeaderCenterMenuRowView(title: L10n.reportLeaderCenterTemplate, value: modelData.templateCountText) { }
            CrewLeaderCenterMenuRowView(title: L10n.reportLeaderCenterSettlement, value: modelData.settlementText) { }
            CrewLeaderCenterMenuRowView(title: L10n.reportLeaderCenterReviews, value: "\(modelData.reviewCount)") { }
          }
          .padding(.vertical, 8)

          divider()

          myCrewSection()
        }
      }

      MercuryButton(L10n.reportLeaderBannerButton) {
        coordinator.push(.report(ReportRoute(route: .createCrewRoom)))
      }
      .padding(.horizontal, 20)
      .padding(.top, 8)
      .padding(.bottom, 20)
    }
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading)
    .alert(error: $modelData.error)
    // 크루 만들기 후 돌아오면 건수와 목록을 다시 받는다.
    .task {
      await modelData.onAppear()
    }
  }

  // MARK: - private method

  private func divider() -> some View {
    Rectangle()
      .fill(Asset.Colors.neutralWeak.color)
      .frame(height: 10)
  }

  private func myCrewSection() -> some View {
    VStack(alignment: .leading, spacing: 16) {
      Text(L10n.reportLeaderCenterMyCrew)
        .fonts(.titleMediumBold)
        .foregroundStyle(Asset.Colors.neutral.color)
        .padding(.horizontal, 20)

      ScrollView(.horizontal) {
        HStack(spacing: 6) {
          ForEach(CrewLeaderCenterFilterType.allCases, id: \.self) { filter in
            ReportCrewFilterChipView(
              title: "\(filter.title) \(modelData.count(for: filter))",
              isSelected: modelData.selectedFilter == filter,
              showsChevron: false
            ) {
              modelData.selectedFilter = filter
            }
          }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 1)
      }
      .scrollIndicators(.hidden)

      // 카드 → 모집 관리(E6) 화면이 아직 없어 누를 수 없다.
      LazyVStack(spacing: 12) {
        if modelData.filteredItems.isEmpty, !modelData.isLoading {
          Text(L10n.reportLeaderCenterEmpty)
            .fonts(.bodySmallMedium)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 40)
        }

        ForEach(modelData.filteredItems) { item in
          ReportCrewItemView(item: item, footer: .crewMember)
        }
      }
      .padding(.horizontal, 20)
    }
    .padding(.vertical, 24)
  }
}

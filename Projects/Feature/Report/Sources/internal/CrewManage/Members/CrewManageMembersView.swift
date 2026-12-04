//
//  CrewManageMembersView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 크루원 전체 (E6-5): 상태 칩(전체, 참가 확정, 결제 대기, 취소)과 크루원 목록 (신청순)
struct CrewManageMembersView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewManageMembersModelData

  init(scheduleID: Int, operationUsecase: CrewOperationUsecasable) {
    self.modelData = CrewManageMembersModelData(scheduleID: scheduleID, operationUsecase: operationUsecase)
  }

  var body: some View {
    VStack(spacing: .zero) {
      MercuryNavigationBar(L10n.reportLeaderCenterCrewMember) {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }

      chips()
        .padding(.top, 8)

      ScrollView(.vertical) {
        if modelData.items.isEmpty {
          if modelData.hasLoaded, !modelData.isLoading {
            Text(modelData.selectedFilter == .all ? L10n.crewManageMembersEmpty : L10n.crewManageMembersFilterEmpty)
              .fonts(.bodySmallMedium)
              .foregroundStyle(Asset.Colors.neutralSubtler.color)
              .frame(maxWidth: .infinity)
              .padding(.vertical, 60)
          }
        } else {
          LazyVStack(spacing: 22) {
            ForEach(modelData.items) { item in
              CrewManageMemberRowView(item: item)
            }
          }
          .padding(.horizontal, 20)
          .padding(.top, 26)
          .padding(.bottom, 24)
        }
      }
    }
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading)
    .alert(error: $modelData.error)
    .task {
      await modelData.onAppear()
    }
  }

  // MARK: - private method

  private func chips() -> some View {
    ScrollView(.horizontal) {
      HStack(spacing: 6) {
        ForEach(CrewManageMemberFilterType.allCases, id: \.self) { filter in
          ReportCrewFilterChipView(
            title: modelData.chipTitle(filter),
            isSelected: modelData.selectedFilter == filter,
            showsChevron: false,
            titleFont: .bodyMiniRegular
          ) {
            Task { await modelData.select(filter) }
          }
        }
      }
      .padding(.horizontal, 20)
      .padding(.vertical, 1)
    }
    .scrollIndicators(.hidden)
  }
}

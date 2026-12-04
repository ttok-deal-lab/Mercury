//
//  PointHistoryView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import Router
import UIComponent

/// 포인트 내역 (D0-2). 설정 탭 '포인트 내역', 포인트 알림(C10)에서 들어온다.
struct PointHistoryView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: PointHistoryModelData

  init(pointUsecase: CrewPointUsecasable) {
    self.modelData = PointHistoryModelData(pointUsecase: pointUsecase)
  }

  var body: some View {
    VStack(spacing: 0) {
      MercuryNavigationBar(L10n.crewMypagePointHistory) {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }

      ScrollView {
        LazyVStack(alignment: .leading, spacing: 0) {
          PointBalanceCardView(balance: modelData.balance)
            .padding(.top, 16)

          filterChips()
            .padding(.top, 24)
            .padding(.bottom, 8)

          if modelData.hasLoaded && modelData.entries.isEmpty {
            Text(L10n.crewPointEmpty)
              .fonts(.bodyMiniMedium)
              .foregroundStyle(Asset.Colors.neutralSubtler.color)
              .frame(maxWidth: .infinity)
              .padding(.top, 80)
          }

          ForEach(modelData.entries) { entry in
            PointEntryRowView(entry: entry)
              .task {
                await modelData.loadNextPageIfNeeded(currentItem: entry)
              }
          }
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 20)
      }
      .refreshable {
        await modelData.refresh()
      }
    }
    .background(.white)
    .navigationBarBackButtonHidden()
    .alert(error: $modelData.error)
    .task {
      await modelData.onAppear()
    }
  }

  private func filterChips() -> some View {
    HStack(spacing: 6) {
      ForEach(PointHistoryFilterType.allCases, id: \.self) { filter in
        ReportCrewFilterChipView(
          title: filter.title,
          isSelected: modelData.filter == filter,
          showsChevron: false,
          titleFont: .bodyMiniRegular
        ) {
          Task { await modelData.select(filter) }
        }
      }
    }
  }
}

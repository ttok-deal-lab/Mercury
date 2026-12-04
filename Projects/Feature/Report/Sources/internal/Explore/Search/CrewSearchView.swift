//
//  CrewSearchView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 크루 검색 (A7 최근 검색어, A8 자동완성, A9 결과, A10 결과 없음). 검색 바 아래 내용만 단계에 따라 바뀐다.
struct CrewSearchView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewSearchModelData
  @FocusState private var isSearchFocused: Bool

  init(
    crewScheduleUsecase: CrewScheduleUsecasable,
    auctionSearchFilterUsecase: AuctionSearchFilterUsecasable,
    localStorageUsecase: LocalStorageUsecasable
  ) {
    self.modelData = CrewSearchModelData(
      crewScheduleUsecase: crewScheduleUsecase,
      auctionSearchFilterUsecase: auctionSearchFilterUsecase,
      localStorageUsecase: localStorageUsecase
    )
  }

  var body: some View {
    VStack(spacing: .zero) {
      CrewSearchBarView(
        text: $modelData.query,
        isFocused: $isSearchFocused,
        onBack: {
          if modelData.backToBridge() {
            isSearchFocused = true
          } else {
            coordinator.pop()
          }
        },
        onClose: { coordinator.pop() },
        onSubmit: {
          // 결과가 없으면 바로 고쳐 쓸 수 있어야 해서 결과를 알 때까지 키보드를 내리지 않는다.
          isSearchFocused = true
          Task {
            await modelData.submit()
            updateFocusAfterSearch()
          }
        }
      )

      Rectangle()
        .fill(Asset.Colors.neutralWeak.color)
        .frame(height: 1)

      switch modelData.phase {
      case .bridge:
        CrewSearchRecentView(
          keywords: modelData.recentKeywords,
          onSelect: { keyword in
            isSearchFocused = false
            Task {
              await modelData.selectRecent(keyword)
              updateFocusAfterSearch()
            }
          },
          onRemove: { keyword in
            Task { await modelData.removeRecent(keyword) }
          },
          onRemoveAll: {
            Task { await modelData.removeAllRecents() }
          }
        )
      case .typing:
        CrewSearchSuggestionListView(
          suggestions: modelData.suggestions,
          keyword: modelData.highlightKeyword,
          onSelect: select
        )
      case .result:
        resultList()
      }
    }
    .frame(maxHeight: .infinity, alignment: .top)
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading)
    .alert(error: $modelData.error)
    .crewFilterSheets(modelData.filter)
    .onChange(of: modelData.query) {
      modelData.queryChanged()
    }
    .task {
      await modelData.onAppear()
      isSearchFocused = true
    }
  }

  // MARK: - private method

  private func select(_ suggestion: CrewSearchSuggestion) {
    switch suggestion.type {
    case .region:
      isSearchFocused = false
      Task {
        await modelData.selectRegion(suggestion)
        updateFocusAfterSearch()
      }
    case .schedule:
      guard let scheduleID = suggestion.scheduleId else { return }
      coordinator.push(.report(ReportRoute(route: .crewDetail(scheduleID: scheduleID))))
    case .leader:
      guard let leaderUserID = suggestion.crewLeaderUserId else { return }
      coordinator.push(.report(ReportRoute(route: .crewLeaderProfile(leaderUserID: leaderUserID))))
    }
  }

  /// 결과가 있으면 키보드를 내리고, 없으면 입력 상태로 둔다 (A10).
  private func updateFocusAfterSearch() {
    guard modelData.phase == .result else { return }
    isSearchFocused = modelData.isNoResult
  }

  @ViewBuilder
  private func resultList() -> some View {
    if modelData.isNoResult {
      CrewSearchEmptyView(showsUpcomingButton: true) {
        isSearchFocused = false
        Task { await modelData.showUpcoming() }
      }
      .frame(maxHeight: .infinity)
    } else {
      ScrollView(.vertical) {
        LazyVStack(spacing: .zero, pinnedViews: [.sectionHeaders]) {
          Section {
            if modelData.isResultEmpty {
              // 필터 때문에 0건이면 칩을 남겨 조건을 풀 수 있게 한다.
              CrewSearchEmptyView(showsUpcomingButton: !modelData.filter.isUpcomingIncluded) {
                Task { await modelData.showUpcoming() }
              }
              .padding(.vertical, 80)
            }

            ForEach(modelData.results) { item in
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
            CrewFilterHeaderView(filter: modelData.filter, title: L10n.crewSearchResult, totalCount: modelData.totalCount)
          }
        }
      }
      .scrollDismissesKeyboard(.immediately)
    }
  }
}

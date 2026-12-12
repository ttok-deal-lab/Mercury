//
//  CrewInterestPickerView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 찜한 물건 불러오기 (E2). 지역 칩, 고른 순서 번호, 매각 물건은 고를 수 없음, 'n개 불러오기'
struct CrewInterestPickerView: View {
  @Environment(\.dismiss) private var dismiss
  @State private var modelData: CrewInterestPickerModelData

  private let onAdd: ([CrewCreatePropertyItem]) -> Void

  init(lockedIDs: [Int], interestUsecase: AuctionInterestUsecasable, onAdd: @escaping ([CrewCreatePropertyItem]) -> Void) {
    _modelData = State(initialValue: CrewInterestPickerModelData(lockedIDs: lockedIDs, interestUsecase: interestUsecase))
    self.onAdd = onAdd
  }

  var body: some View {
    VStack(spacing: .zero) {
      CrewCreateNavigationBarView(title: L10n.crewCreateLoadInterest) {
        dismiss()
      }

      if modelData.hasLoaded && modelData.items.isEmpty {
        Text(L10n.crewCreateInterestEmpty)
          .fonts(.bodySmallMedium)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
          .frame(maxWidth: .infinity, maxHeight: .infinity)
      } else {
        regionChips()

        CrewPickCountHeaderView(
          title: L10n.crewCreateInterestCount,
          count: modelData.visibleItems.count,
          selectedCount: modelData.selection.totalCount
        )
        .padding(.horizontal, 20)
        .padding(.top, 24)
        .padding(.bottom, 4)

        ScrollView(.vertical) {
          LazyVStack(spacing: 32) {
            ForEach(modelData.visibleItems) { item in
              CrewPropertyPickRowView(item: item, order: modelData.selection.order(of: item.id)) {
                modelData.toggle(item)
              }
            }
          }
          .padding(.horizontal, 20)
          .padding(.vertical, 20)
        }
      }

      CrewBottomButtonBarView {
        // 이미 1/3 에 있는 물건도 선택으로 보이니 헤더처럼 전체 개수를 센다. 누르면 새로 고른 것만 붙는다.
        CrewButtonView(
          title: L10n.crewCreateLoadCount(modelData.selection.totalCount),
          isEnabled: modelData.selection.totalCount > 0
        ) {
          onAdd(modelData.newItems)
          dismiss()
        }
      }
      .padding(.top, 8)
    }
    .frame(maxHeight: .infinity, alignment: .top)
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading)
    .alert(error: $modelData.error)
    .task {
      await modelData.onAppear()
    }
  }

  // MARK: - private method

  private func regionChips() -> some View {
    ScrollView(.horizontal, showsIndicators: false) {
      HStack(spacing: 6) {
        ReportCrewFilterChipView(title: L10n.reportFilterAll, isSelected: modelData.selectedRegion == nil, showsChevron: false) {
          modelData.selectedRegion = nil
        }
        ForEach(modelData.regions, id: \.self) { region in
          ReportCrewFilterChipView(title: region, isSelected: modelData.selectedRegion == region, showsChevron: false) {
            modelData.selectedRegion = region
          }
        }
      }
      .padding(.horizontal, 20)
    }
    .padding(.top, 8)
  }
}

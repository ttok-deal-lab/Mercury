//
//  CrewPropertySearchView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 물건 검색 (E2-1). 이름이나 주소로 찾고, 고른 물건은 순서 번호, 'n개 추가'
struct CrewPropertySearchView: View {
  @Environment(\.dismiss) private var dismiss
  @State private var modelData: CrewPropertySearchModelData
  @FocusState private var isFocused: Bool

  private let onAdd: ([CrewCreatePropertyItem]) -> Void

  init(lockedIDs: [Int], auctionListUsecase: AuctionSalesListUsecasable, onAdd: @escaping ([CrewCreatePropertyItem]) -> Void) {
    _modelData = State(initialValue: CrewPropertySearchModelData(lockedIDs: lockedIDs, auctionListUsecase: auctionListUsecase))
    self.onAdd = onAdd
  }

  var body: some View {
    VStack(spacing: .zero) {
      searchBar()

      Rectangle()
        .fill(Asset.Colors.neutralWeak.color)
        .frame(height: 1)

      if modelData.hasSearched {
        if modelData.results.isEmpty {
          Text(L10n.crewCreateSearchEmpty)
            .fonts(.bodySmallMedium)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        } else {
          CrewPickCountHeaderView(
            title: L10n.crewCreateSearchCount,
            count: modelData.totalCount,
            selectedCount: modelData.selection.totalCount
          )
          .padding(.horizontal, 20)
          .padding(.top, 16)
          .padding(.bottom, 4)

          ScrollView(.vertical) {
            LazyVStack(spacing: 32) {
              ForEach(modelData.results) { item in
                CrewPropertyPickRowView(item: item, order: modelData.selection.order(of: item.id)) {
                  modelData.toggle(item)
                }
                .task {
                  await modelData.loadNextPageIfNeeded(currentItem: item)
                }
              }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 20)
          }
          .scrollDismissesKeyboard(.immediately)
        }
      } else {
        Spacer(minLength: 0)
      }

      CrewBottomButtonBarView {
        CrewButtonView(
          title: L10n.crewCreateAddCount(modelData.newItems.count),
          isEnabled: !modelData.newItems.isEmpty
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
    .onChange(of: modelData.query) {
      modelData.queryChanged()
    }
    .onAppear {
      isFocused = true
    }
  }

  // MARK: - private method

  private func searchBar() -> some View {
    HStack(spacing: 8) {
      Button {
        dismiss()
      } label: {
        Asset.Images.arrowLeft.image
          .frame(width: 28, height: 28)
      }

      ZStack(alignment: .leading) {
        if modelData.query.isEmpty {
          Text(L10n.crewCreateSearchPlaceholder)
            .fonts(.bodyMediumRegular)
            .foregroundStyle(Asset.Colors.neutralSubtle.color)
            .lineLimit(1)
        }
        TextField("", text: $modelData.query)
          .fonts(.bodyMediumRegular)
          .foregroundStyle(Asset.Colors.neutral.color)
          .focused($isFocused)
          .submitLabel(.search)
          .autocorrectionDisabled()
          .onSubmit {
            // 결과가 있으면 키보드를 내려 목록을 보이고, 없으면 바로 고쳐 쓰게 둔다 (A9 와 같게).
            Task {
              await modelData.submit()
              isFocused = modelData.results.isEmpty
            }
          }
      }
      .padding(.horizontal, 16)
      .frame(height: 42)
      .background(Asset.Colors.neutralLight.color)
      .clipShape(RoundedRectangle(cornerRadius: 8))

      Button {
        dismiss()
      } label: {
        Text(L10n.commonClose)
          .fonts(.bodyMediumRegular)
          .foregroundStyle(Asset.Colors.neutralSubtler.color)
      }
    }
    .padding(.leading, 16)
    .padding(.trailing, 20)
    .padding(.vertical, 12)
  }
}

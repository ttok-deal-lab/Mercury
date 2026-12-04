//
//  BlockedUserListView.swift
//  Setting
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 차단한 사용자 (B1-7). 설정(B1-6) '차단한 사용자' 에서 들어온다.
struct BlockedUserListView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: BlockedUserListModelData

  init(crewCommunityUsecase: CrewCommunityUsecasable) {
    self.modelData = BlockedUserListModelData(crewCommunityUsecase: crewCommunityUsecase)
  }

  var body: some View {
    VStack(alignment: .leading, spacing: 0) {
      MercuryNavigationBar(L10n.crewBlockedTitle) {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }

      ScrollView {
        LazyVStack(alignment: .leading, spacing: 0) {
          Text(L10n.crewBlockedGuide)
            .fonts(.bodyMicroRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
            .padding(.top, 16)
            .padding(.bottom, 12)

          if modelData.hasLoaded && modelData.users.isEmpty {
            Text(L10n.crewBlockedEmpty)
              .fonts(.bodyMiniMedium)
              .foregroundStyle(Asset.Colors.neutralSubtler.color)
              .frame(maxWidth: .infinity)
              .padding(.top, 120)
          }

          ForEach(modelData.users) { user in
            BlockedUserRowView(
              user: user,
              isUnblocking: modelData.unblockingUserIDs.contains(user.id)
            ) {
              unblock(user)
            }
            .task {
              await modelData.loadNextPageIfNeeded(currentItem: user)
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

  private func unblock(_ user: CrewUserBlock) {
    Task {
      guard await modelData.unblock(user) else { return }
      MercuryToast.shared.present(
        title: L10n.crewBlockedToast(user.nickname ?? L10n.crewBlockedUnknown),
        toastType: .common
      )
    }
  }
}

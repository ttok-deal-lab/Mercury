//
//  CrewNoticeListView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import AppFoundation
import Domain
import Router
import UIComponent

/// 크루장 공지 전체 (C3-1). 자동 공지와 크루장 공지를 최신순으로 보여준다.
struct CrewNoticeListView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: CrewNoticeListModelData

  init(scheduleID: Int, crewNoticeUsecase: CrewNoticeUsecasable) {
    self.modelData = CrewNoticeListModelData(scheduleID: scheduleID, crewNoticeUsecase: crewNoticeUsecase)
  }

  var body: some View {
    VStack(spacing: .zero) {
      MercuryNavigationBar(L10n.crewNoticeTitle, titleFont: .bodyLargeBold) {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }

      ScrollView(.vertical) {
        if modelData.hasLoaded, modelData.notices.isEmpty {
          emptyView()
        } else {
          noticeList()
        }
      }
      .refreshable {
        await modelData.refresh()
      }
    }
    .background(Asset.Colors.neutralWhite.color)
    .navigationBarBackButtonHidden()
    .loading(modelData.isLoading)
    .alert(error: $modelData.error) {
      if !modelData.hasLoaded {
        coordinator.pop()
      }
    }
    .onChange(of: modelData.isForbidden) { _, isForbidden in
      guard isForbidden else { return }
      presentForbiddenAlert()
    }
    .task {
      await modelData.onAppear()
    }
  }

  // MARK: - private method

  private func noticeList() -> some View {
    LazyVStack(spacing: .zero) {
      ForEach(modelData.notices) { notice in
        CrewNoticeRowView(notice: notice)
          .overlay(alignment: .bottom) {
            if notice.id != modelData.notices.last?.id {
              Rectangle()
                .fill(Asset.Colors.neutralWeak.color)
                .frame(height: 1)
            }
          }
          .task {
            await modelData.loadMoreIfNeeded(current: notice)
          }
      }
    }
    .padding(.horizontal, 20)
  }

  private func emptyView() -> some View {
    Text(L10n.crewNoticeEmpty)
      .fonts(.bodySmallMedium)
      .foregroundStyle(Asset.Colors.neutralSubtler.color)
      .frame(maxWidth: .infinity)
      .padding(.top, 120)
  }

  /// 참가를 취소했거나 크루가 끝나 볼 수 없게 된 경우. 확인을 누르면 상세로 돌아간다.
  private func presentForbiddenAlert() {
    MercuryAlert.shared.present(
      type: .confirmable(
        information: AlertConfirmInformation(
          title: L10n.crewNoticeForbiddenTitle,
          description: L10n.crewNoticeForbiddenDesc,
          confirmButtonTitle: L10n.commonConfirm,
          onConfirm: {
            coordinator.pop()
          }
        )
      )
    )
  }
}

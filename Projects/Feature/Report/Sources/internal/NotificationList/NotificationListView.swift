//
//  NotificationListView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import Router
import UIComponent

/// 알림 (C10). 임장크루 탭 위쪽 알림 아이콘에서 들어온다.
struct NotificationListView: View {
  @EnvironmentObject private var coordinator: NavigationCoordinator<FeatureRoute>
  @State private var modelData: NotificationListModelData

  init(notificationUsecase: UserNotificationUsecasable) {
    self.modelData = NotificationListModelData(notificationUsecase: notificationUsecase)
  }

  var body: some View {
    VStack(spacing: 0) {
      MercuryNavigationBar(L10n.settingNoti) {
        Button {
          coordinator.pop()
        } label: {
          Asset.Images.arrowLeft.image
        }
      }

      filterChips()
        .padding(.top, 12)
        .padding(.horizontal, 20)
        .padding(.bottom, 12)

      ScrollView {
        LazyVStack(alignment: .leading, spacing: 0) {
          if modelData.hasLoaded && modelData.visibleNotifications.isEmpty {
            Text(L10n.crewNotificationEmpty)
              .fonts(.bodyMiniMedium)
              .foregroundStyle(Asset.Colors.neutralSubtler.color)
              .frame(maxWidth: .infinity)
              .padding(.top, 120)
          }

          ForEach(modelData.visibleNotifications) { notification in
            Button {
              open(notification)
            } label: {
              NotificationRowView(notification: notification)
            }
            .buttonStyle(.plain)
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
      ForEach(NotificationFilterType.allCases, id: \.self) { filter in
        ReportCrewFilterChipView(
          title: filter.title,
          isSelected: modelData.filter == filter,
          showsChevron: false,
          titleFont: .bodyMiniRegular
        ) {
          modelData.select(filter)
        }
      }
      Spacer(minLength: 0)
    }
  }

  private func open(_ notification: UserNotification) {
    guard let route = notification.destination else { return }
    coordinator.push(.report(ReportRoute(route: route)))
  }
}

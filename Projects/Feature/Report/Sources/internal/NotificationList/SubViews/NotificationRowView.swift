//
//  NotificationRowView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 알림 한 줄: 종류 아이콘, 제목, 내용, 지난 시각. 확인하지 않은 알림은 아이콘을 primary 로 칠하고 오른쪽에 점을 찍는다.
struct NotificationRowView: View {
  let notification: UserNotification

  var body: some View {
    HStack(alignment: .top, spacing: 12) {
      icon()

      VStack(alignment: .leading, spacing: 4) {
        HStack(alignment: .firstTextBaseline, spacing: 8) {
          Text(notification.title)
            .fonts(.bodyMediumMedium)
            .foregroundStyle(Asset.Colors.neutral.color)
            .lineLimit(1)
          Spacer(minLength: 0)
          if let createdAt = notification.createdAt {
            Text(CrewFormat.relativeTime(createdAt))
              .fonts(.bodyMicroRegular)
              .foregroundStyle(Asset.Colors.neutralSubtle.color)
          }
        }

        HStack(alignment: .center, spacing: 8) {
          Text(notification.description ?? "")
            .fonts(.bodyMiniRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
            .lineLimit(1)
            .truncationMode(.tail)
          Spacer(minLength: 0)
          if !notification.isRead {
            Circle()
              .fill(Asset.Colors.primary.color)
              .frame(width: 6, height: 6)
          }
        }
      }
    }
    .padding(.vertical, 17)
    .contentShape(Rectangle())
  }

  private func icon() -> some View {
    Image(systemName: notification.type?.symbolName ?? "bell")
      .font(.system(size: 15, weight: .regular))
      .foregroundStyle(notification.isRead ? Asset.Colors.neutralSubtler.color : Asset.Colors.primary.color)
      .frame(width: 40, height: 40)
      .background(notification.isRead ? Asset.Colors.neutralLight.color : Asset.Colors.primaryLight.color)
      .clipShape(Circle())
  }
}

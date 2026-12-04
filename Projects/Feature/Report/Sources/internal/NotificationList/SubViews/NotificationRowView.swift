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

      VStack(alignment: .leading, spacing: 2) {
        HStack(alignment: .firstTextBaseline, spacing: 8) {
          Text(notification.title)
            .fonts(.bodyMediumRegular)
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
          descriptionText()
            .fonts(.bodyMiniRegular)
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
    .padding(.vertical, 16)
    .contentShape(Rectangle())
  }

  /// 서버는 두 정보 사이를 NBSP 3개로 나눠 보낸다 (예: '상도동 빌라 임장␣␣␣29,000원과 1,000P 환불').
  /// 정보 구분 규칙대로 첫 정보만 한 단계 진하게 보인다.
  private func descriptionText() -> Text {
    let description = notification.description ?? ""
    let separator = "\u{00A0}\u{00A0}\u{00A0}"
    guard let range = description.range(of: separator) else {
      return Text(description).foregroundStyle(Asset.Colors.neutralSubtler.color)
    }
    let first = String(description[..<range.lowerBound])
    let rest = String(description[range.lowerBound...])
    return Text(first).foregroundStyle(Asset.Colors.neutral.color)
      + Text(rest).foregroundStyle(Asset.Colors.neutralSubtler.color)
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

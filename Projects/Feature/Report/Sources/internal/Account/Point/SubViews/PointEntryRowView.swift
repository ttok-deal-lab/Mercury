//
//  PointEntryRowView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 포인트 내역 한 줄: 제목, 날짜와 관련 크루, 오른쪽에 증감(적립 primary)과 소멸 예정일
struct PointEntryRowView: View {
  let entry: CrewPointEntry

  private var isIncrease: Bool {
    entry.type?.isIncrease ?? false
  }

  var body: some View {
    HStack(alignment: .center, spacing: 8) {
      VStack(alignment: .leading, spacing: 6) {
        Text(entry.title)
          .fonts(.bodyMediumRegular)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)

        // 정보 구분: 기호 없이 첫 항목(날짜)을 한 단계 진한 색으로, 사이 간격으로 나눈다.
        HStack(spacing: 8) {
          if let createdAt = entry.createdAt {
            Text(CrewFormat.shortDate(createdAt))
              .fonts(.bodyMiniRegular)
              .foregroundStyle(Asset.Colors.neutral.color)
          }
          if let scheduleTitle = entry.relatedScheduleTitle, !scheduleTitle.isEmpty {
            Text(scheduleTitle)
              .fonts(.bodyMiniRegular)
              .foregroundStyle(Asset.Colors.neutralSubtler.color)
              .lineLimit(1)
          }
        }
      }

      Spacer(minLength: 0)

      VStack(alignment: .trailing, spacing: 4) {
        Text(CrewFormat.signedPoint(isIncrease ? entry.amount : -entry.amount))
          .fonts(.bodySmallBold)
          .foregroundStyle(isIncrease ? Asset.Colors.primary.color : Asset.Colors.neutral.color)
        if let expiresAt = entry.expiresAt {
          Text(L10n.crewPointExpireDate(CrewFormat.fullDate(expiresAt)))
            .fonts(.bodyMicroRegular)
            .foregroundStyle(Asset.Colors.neutralSubtle.color)
        }
      }
      .layoutPriority(1)
    }
    .padding(.vertical, 13)
  }
}

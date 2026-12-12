//
//  CrewReviewCrewHeaderView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 리뷰를 쓰는 크루: 첫 대상 물건 사진, 제목, 크루장과 임장일
struct CrewReviewCrewHeaderView: View {

  let schedule: CrewSchedule

  var body: some View {
    HStack(spacing: 12) {
      CachedAsyncImage(url: schedule.properties.first?.pictureURL) { image in
        image
          .resizable()
          .scaledToFill()
      } placeholder: {
        Asset.Colors.neutralWeak.color
          .overlay {
            // 여러 색으로 그린 그림 아이콘이라 원래 색으로 둔다.
            Asset.Images.gallery.image
              .resizable()
              .scaledToFit()
              .frame(width: 20, height: 20)
          }
      }
      .frame(width: 56, height: 56)
      .clipShape(RoundedRectangle(cornerRadius: 8))

      VStack(alignment: .leading, spacing: 6) {
        Text(schedule.title)
          .fonts(.bodyMediumBold)
          .foregroundStyle(Asset.Colors.neutral.color)
          .lineLimit(1)

        HStack(spacing: 8) {
          if let leaderName = schedule.leader?.leaderName {
            Text(leaderName)
              .foregroundStyle(Asset.Colors.neutral.color)
          }
          if let meetingStartAt = schedule.meetingStartAt {
            Text(CrewFormat.shortDate(meetingStartAt))
              .foregroundStyle(Asset.Colors.neutralSubtler.color)
          }
        }
        .fonts(.bodyMiniMedium)
        .lineLimit(1)
      }

      Spacer(minLength: 0)
    }
  }
}

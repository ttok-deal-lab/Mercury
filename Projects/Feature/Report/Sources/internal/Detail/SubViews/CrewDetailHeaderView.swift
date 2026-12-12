//
//  CrewDetailHeaderView.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import UIComponent

/// 상세 첫 화면의 큰 라벨, 제목, 지역과 일시
struct CrewDetailHeaderView: View {

  let schedule: CrewSchedule
  let status: CrewMemberDisplayStatusType
  let countdown: CrewCountdownType?

  var body: some View {
    VStack(alignment: .leading, spacing: .zero) {
      HStack(spacing: 4) {
        CrewStatusLabelView(title: status.title, tone: status.tone, size: .large)

        if let countdown {
          CrewCountdownLabelView(countdown: countdown, size: .large)
        }
      }
      .padding(.bottom, 15)

      Text(schedule.title)
        .fonts(.titleLargeBold)
        .foregroundStyle(Asset.Colors.neutral.color)
        .multilineTextAlignment(.leading)
        .padding(.bottom, 7)

      // 정보 구분은 기호 없이 글자 굵기와 간격으로 한다.
      HStack(spacing: 10) {
        Text(regionName)
          .fonts(.bodyMiniMedium)
          .foregroundStyle(Asset.Colors.neutral.color)

        if let meetingStartAt = schedule.meetingStartAt {
          Text(CrewFormat.listDateTime(meetingStartAt))
            .fonts(.bodyMiniRegular)
            .foregroundStyle(Asset.Colors.neutralSubtler.color)
        }
      }
    }
    .frame(maxWidth: .infinity, alignment: .leading)
  }

  // MARK: - private method

  /// 예) 서울 관악구 봉천동
  private var regionName: String {
    [CrewFormat.shortProvinceName(schedule.province), schedule.city, schedule.district]
      .filter { !$0.isEmpty }
      .joined(separator: " ")
  }
}

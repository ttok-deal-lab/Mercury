//
//  ReportDebugLeaderStateGalleryView.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

#if DEBUG
import SwiftUI

import Domain
import UIComponent

/// 상태 표(크루장) 7행: 라벨, 카운트다운, 모집 관리 하단 버튼
struct ReportDebugLeaderStateGalleryView: View {

  private typealias Fixture = ReportDebugGalleryFixture

  private let serverStatuses: [CrewScheduleStatusType] = [.draft, .upcoming, .recruiting, .closed, .completed, .failed, .cancelled]

  var body: some View {
    VStack(alignment: .leading, spacing: 20) {
      ForEach(serverStatuses, id: \.self) { serverStatus in
        let schedule = Fixture.schedule(status: serverStatus, role: .leader)
        let status = ReportCrewStatusType(serverStatus)
        let countdown = CrewCountdownType(status: status, schedule: schedule, now: Fixture.now)
        let bottomAction = CrewManageBottomActionType(status: status)

        ReportDebugGalleryRowView(caption: serverStatus.rawValue) {
          HStack(spacing: 4) {
            CrewStatusLabelView(title: status.title, tone: status.tone, size: .large)
            if let countdown {
              CrewStatusLabelView(title: countdown.title(now: Fixture.now), tone: countdown.tone, size: .large)
            }
            Spacer()
            if let title = bottomAction.title {
              CrewButtonView(title: title, size: .small, isFullWidth: false, action: { })
            } else {
              Text("하단 버튼 없음")
                .fonts(.bodyMicroRegular)
                .foregroundStyle(Asset.Colors.neutralSubtle.color)
            }
          }
        }
      }
    }
  }
}
#endif

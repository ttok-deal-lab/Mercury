//
//  ReportDebugMemberStateGalleryView.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

#if DEBUG
import SwiftUI

import Domain
import UIComponent

/// 상태 표(크루원, 일반 사용자) 12행을 서버 상태 조합에서 매핑해 그린다.
struct ReportDebugMemberStateGalleryView: View {

  private typealias Fixture = ReportDebugGalleryFixture

  private struct Row: Identifiable {
    let id: String
    let schedule: CrewSchedule
    var isCancelRecord = false
  }

  private var rows: [Row] {
    [
      Row(id: "모집예정: UPCOMING / 없음", schedule: Fixture.schedule(status: .upcoming)),
      Row(id: "모집중: RECRUITING / 없음", schedule: Fixture.schedule(status: .recruiting)),
      Row(id: "정원 마감: RECRUITING (남은 자리 0) / 없음", schedule: Fixture.schedule(status: .recruiting, remainingSeats: 0)),
      Row(id: "결제 대기: RECRUITING / PENDING_PAYMENT", schedule: Fixture.schedule(status: .recruiting, matchStatus: .pendingPayment)),
      Row(id: "참가 확정: RECRUITING / CONFIRMED", schedule: Fixture.schedule(status: .recruiting, matchStatus: .confirmed)),
      Row(id: "모집 마감: CLOSED / 없음", schedule: Fixture.schedule(status: .closed)),
      Row(id: "성사: CLOSED / CONFIRMED", schedule: Fixture.schedule(status: .closed, matchStatus: .confirmed)),
      Row(id: "임장 완료: COMPLETED / COMPLETED", schedule: Fixture.schedule(status: .completed, matchStatus: .completed)),
      Row(id: "미성사: FAILED / CANCELLED_BY_SYSTEM", schedule: Fixture.schedule(status: .failed, matchStatus: .cancelledBySystem, cancelReasonCode: .recruitFailed)),
      Row(id: "크루 취소: CANCELLED / CANCELLED_BY_LEADER", schedule: Fixture.schedule(status: .cancelled, matchStatus: .cancelledByLeader, cancelReasonCode: .scheduleCancelled)),
      Row(id: "내가 취소: 모든 상태 / CANCELLED_BY_USER (취소/환불 카드에서 진입)", schedule: Fixture.schedule(status: .recruiting, matchStatus: .cancelledByUser, cancelReasonCode: .user), isCancelRecord: true),
      Row(id: "결제 만료: RECRUITING / CANCELLED_BY_SYSTEM", schedule: Fixture.schedule(status: .recruiting, matchStatus: .cancelledBySystem, cancelReasonCode: .paymentExpired)),
      Row(id: "표 밖: 내가 취소한 뒤 목록에서 다시 진입 (재신청)", schedule: Fixture.schedule(status: .recruiting, matchStatus: .cancelledByUser, cancelReasonCode: .user)),
      Row(id: "표 밖: 크루장이 차단 (참가 불가)", schedule: Fixture.schedule(status: .recruiting, isBlockedByLeader: true))
    ]
  }

  var body: some View {
    VStack(alignment: .leading, spacing: 20) {
      ForEach(rows) { row in
        let status = CrewMemberDisplayStatusType(schedule: row.schedule)
        let countdown = CrewCountdownType(status: status, schedule: row.schedule, now: Fixture.now)
        let bottomAction = CrewDetailBottomActionType(status: status, schedule: row.schedule, isCancelRecord: row.isCancelRecord)
        let cardActions = CrewCardActionType.actions(for: status)

        ReportDebugGalleryRowView(caption: row.id) {
          VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 4) {
              CrewStatusLabelView(title: status.title, tone: status.tone)
              if let countdown {
                CrewStatusLabelView(title: countdown.title(now: Fixture.now), tone: countdown.tone)
              }
              Spacer()
              HStack(spacing: 6) {
                ForEach(cardActions, id: \.self) { action in
                  CrewButtonView(
                    title: action.title,
                    style: action.isPrimary ? .primary : .secondary,
                    size: .small,
                    isFullWidth: false,
                    action: { }
                  )
                }
              }
            }

            if bottomAction == .none {
              Text("하단 버튼 없음")
                .fonts(.bodyMicroRegular)
                .foregroundStyle(Asset.Colors.neutralSubtle.color)
            } else {
              HStack(spacing: 8) {
                if let secondaryTitle = bottomAction.secondaryTitle {
                  CrewButtonView(title: secondaryTitle, style: .secondary, size: .regular, action: { })
                }
                if let primaryTitle = bottomAction.primaryTitle {
                  CrewButtonView(
                    title: primaryTitle,
                    style: bottomAction.primaryStyle,
                    size: .regular,
                    isEnabled: bottomAction.isEnabled,
                    action: { }
                  )
                }
              }
            }
          }
        }
      }
    }
  }
}
#endif

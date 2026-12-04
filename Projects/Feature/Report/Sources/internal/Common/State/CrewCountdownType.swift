//
//  CrewCountdownType.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

import Domain
import UIComponent

/// 상태 라벨 옆 카운트다운. 한 화면에 하나만 쓰고 상태가 끝나면 숨긴다.
enum CrewCountdownType: Equatable {
  /// 모집 시작까지
  case open(days: Int)
  /// 모집 마감까지
  case deadline(days: Int)
  /// 임장일까지
  case meeting(days: Int)
  /// 결제 마감 시각. 남은 시간은 매초 바뀐다.
  case payment(dueAt: Date)

  /// 마감 D-3 이하와 결제 시간은 critical
  var tone: CrewLabelToneType {
    switch self {
    case let .deadline(days): days <= 3 ? .critical : .neutral
    case .payment: .critical
    case .open, .meeting: .neutral
    }
  }

  /// 예) 오픈 D-2, 마감 D-3, 임장 D-day, 29:41 남음
  func title(now: Date = Date()) -> String {
    switch self {
    case let .open(days): L10n.reportCrewListOpen(CrewFormat.dDayValue(days))
    case let .deadline(days): L10n.reportCrewListDeadline(CrewFormat.dDayValue(days))
    case let .meeting(days): L10n.reportCrewListMeeting(CrewFormat.dDayValue(days))
    case let .payment(dueAt): CrewFormat.remainingTime(until: dueAt, now: now)
    }
  }
}

extension CrewCountdownType {
  /// 크루원, 일반 사용자 표시 상태의 카운트다운. 기준 일시가 없으면 nil
  init?(status: CrewMemberDisplayStatusType, schedule: CrewSchedule, now: Date = Date()) {
    switch status {
    case .upcoming:
      guard let recruitStartAt = schedule.recruitStartAt else { return nil }
      self = .open(days: CrewFormat.daysUntil(recruitStartAt, now: now))
    case .recruiting, .seatFull, .confirmed:
      guard let recruitEndAt = schedule.recruitEndAt else { return nil }
      self = .deadline(days: CrewFormat.daysUntilDeadline(recruitEndAt, now: now))
    case .pendingPayment:
      guard let paymentDueAt = schedule.viewer?.match?.paymentDueAt else { return nil }
      self = .payment(dueAt: paymentDueAt)
    case .success:
      guard let meetingStartAt = schedule.meetingStartAt else { return nil }
      self = .meeting(days: CrewFormat.daysUntil(meetingStartAt, now: now))
    case .recruitClosed, .completed, .failed, .cancelled, .cancelledByMe, .paymentExpired:
      return nil
    }
  }

  /// 크루 자체 상태(목록 카드, 크루장 화면)의 카운트다운
  init?(status: ReportCrewStatusType, schedule: CrewSchedule, now: Date = Date()) {
    switch status {
    case .upcoming:
      guard let recruitStartAt = schedule.recruitStartAt else { return nil }
      self = .open(days: CrewFormat.daysUntil(recruitStartAt, now: now))
    case .recruiting:
      guard let recruitEndAt = schedule.recruitEndAt else { return nil }
      self = .deadline(days: CrewFormat.daysUntilDeadline(recruitEndAt, now: now))
    case .success:
      guard let meetingStartAt = schedule.meetingStartAt else { return nil }
      self = .meeting(days: CrewFormat.daysUntil(meetingStartAt, now: now))
    case .draft, .completed, .failed, .cancelled:
      return nil
    }
  }
}

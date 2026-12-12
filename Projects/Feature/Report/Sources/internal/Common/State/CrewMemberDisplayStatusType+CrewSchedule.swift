//
//  CrewMemberDisplayStatusType+CrewSchedule.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

import Domain

extension CrewMemberDisplayStatusType {
  /// 상세 응답처럼 보는 사람의 신청(viewer.match)이 실린 크루
  init(schedule: CrewSchedule) {
    self.init(
      scheduleStatus: schedule.status,
      remainingSeats: schedule.remainingSeats,
      matchStatus: schedule.viewer?.match?.status,
      cancelReasonCode: schedule.viewer?.match?.cancelReasonCode
    )
  }

  init(
    scheduleStatus: CrewScheduleStatusType?,
    remainingSeats: Int,
    matchStatus: CrewMatchStatusType?,
    cancelReasonCode: CrewMatchCancelReasonCodeType?
  ) {
    switch matchStatus {
    case .none:
      self = Self.withoutMatch(scheduleStatus: scheduleStatus, remainingSeats: remainingSeats)
    case .pendingPayment:
      // 결제 대기 중에 크루가 취소되면 서버가 신청도 취소하지만, 응답이 엇갈려도 결제를 열지 않는다.
      self = scheduleStatus == .cancelled ? .cancelled : .pendingPayment
    case .confirmed:
      switch scheduleStatus {
      case .closed: self = .success
      case .completed: self = .completed
      case .failed: self = .failed
      case .cancelled, .deleted: self = .cancelled
      case .draft, .upcoming, .recruiting, .none: self = .confirmed
      }
    case .completed:
      self = .completed
    case .cancelledByUser:
      self = .cancelledByMe
    case .cancelledByLeader:
      self = .cancelled
    case .cancelledBySystem:
      switch cancelReasonCode {
      case .paymentExpired: self = .paymentExpired
      case .recruitFailed: self = .failed
      case .scheduleCancelled, .operatorCancelled, .userSuspended: self = .cancelled
      case .user: self = .cancelledByMe
      case .none:
        // 취소 구분이 없는 응답은 크루 상태로 추정한다.
        switch scheduleStatus {
        case .failed: self = .failed
        case .cancelled, .deleted: self = .cancelled
        case .draft, .upcoming, .recruiting, .closed, .completed, .none: self = .paymentExpired
        }
      }
    }
  }

  private static func withoutMatch(scheduleStatus: CrewScheduleStatusType?, remainingSeats: Int) -> Self {
    switch scheduleStatus {
    case .upcoming: .upcoming
    case .recruiting, .none: remainingSeats <= 0 ? .seatFull : .recruiting
    // 작성 중 크루는 크루장만 볼 수 있어 여기 오지 않는다. 오더라도 신청은 막는다.
    case .closed, .draft: .recruitClosed
    case .completed: .completed
    case .failed: .failed
    case .cancelled, .deleted: .cancelled
    }
  }
}

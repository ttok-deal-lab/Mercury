//
//  CrewCancelReasonText.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain
import UIComponent

/// 취소된 크루 상세(C2-4)의 환불 안내 상자 아래 사유 줄.
/// 내가 취소한 건은 라벨이 이미 '내가 취소' 라 사유 줄이 없다.
enum CrewCancelReasonText {
  static func text(schedule: CrewSchedule, status: CrewMemberDisplayStatusType) -> String? {
    switch schedule.viewer?.match?.cancelReasonCode {
    case .recruitFailed:
      return failed(schedule)
    case .operatorCancelled:
      return L10n.crewCancelReasonOperator
    case .scheduleCancelled:
      return leader(schedule)
    case .paymentExpired:
      return L10n.crewCancelReasonExpired
    case .user, .userSuspended:
      return nil
    case .none:
      // 취소 구분이 없는 응답은 표시 상태와 크루를 취소한 쪽으로 추정한다.
      switch status {
      case .failed: return failed(schedule)
      case .cancelled: return schedule.cancelledBy == .operator ? L10n.crewCancelReasonOperator : leader(schedule)
      case .paymentExpired: return L10n.crewCancelReasonExpired
      default: return nil
      }
    }
  }

  // MARK: - private method

  /// 예) 성사 기준 5명이 모이지 않아 ↵ 크루가 취소됐어요.
  private static func failed(_ schedule: CrewSchedule) -> String {
    L10n.crewCancelReasonFailed("\(schedule.requiredParticipants)")
  }

  /// 크루장이 적은 취소 글이 있으면 다음 줄에 붙인다.
  private static func leader(_ schedule: CrewSchedule) -> String {
    guard let note = schedule.cancelReason?.trimmingCharacters(in: .whitespacesAndNewlines), !note.isEmpty else {
      return L10n.crewCancelReasonLeader
    }
    return L10n.crewCancelReasonLeader + "\n" + L10n.crewCancelReasonNote(note)
  }
}

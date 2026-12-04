//
//  MyCrewCardItem.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 내 크루 카드 한 장 (C1, C2-1~C2-3). 표시 상태로 라벨, 카운트다운, 버튼을 정한다.
struct MyCrewCardItem: Identifiable {
  let match: CrewMatch
  let status: CrewMemberDisplayStatusType

  var id: Int { match.id }

  init(match: CrewMatch) {
    self.match = match
    self.status = CrewMemberDisplayStatusType(
      scheduleStatus: match.schedule?.status,
      remainingSeats: match.schedule?.remainingSeats ?? 0,
      matchStatus: match.status,
      cancelReasonCode: match.cancelReasonCode
    )
  }

  /// 결제 대기의 남은 시간은 크루 요약이 아니라 신청에 실려 온다.
  var countdown: CrewCountdownType? {
    if status == .pendingPayment {
      return match.paymentDueAt.map { .payment(dueAt: $0) }
    }
    guard let schedule = match.schedule else { return nil }
    return CrewCountdownType(status: status, schedule: schedule)
  }

  /// 취소/환불 카드는 취소된 크루 상세(C2-4)로 간다.
  var isCancelRecord: Bool {
    switch status {
    case .failed, .cancelled, .cancelledByMe, .paymentExpired: true
    default: false
    }
  }

  /// 완료 카드는 리뷰와 보고서 여부로 버튼을 고른다 (리뷰 작성 또는 수정, 크루장 보고서, 보고서 제출 또는 보기).
  var actions: [CrewCardActionType] {
    guard status == .completed else {
      return CrewCardActionType.actions(for: status)
    }
    var actions: [CrewCardActionType] = [match.isReviewWritten ? .editReview : .writeReview]
    if !match.isReportSubmitted, match.leaderReportCount > 0 {
      actions.append(.leaderReport)
    }
    actions.append(match.isReportSubmitted ? .viewReport : .submitReport)
    return actions
  }
}

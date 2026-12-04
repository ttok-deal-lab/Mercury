//
//  CrewDetailBottomActionType.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

import Domain
import UIComponent

/// 크루 상세 하단 버튼 (크루원, 일반 사용자). 비활성 버튼은 불가 사유를 문구로 보여준다.
enum CrewDetailBottomActionType: Equatable, CaseIterable {
  case none
  case openAlarm
  /// 오픈 알림을 신청해 둔 상태. 누르면 취소한다.
  case openAlarmOn
  case apply
  /// 정원이 다 찼어요 (비활성)
  case seatFull
  /// 신청 취소 + 결제하기
  case payOrCancelApply
  case cancelJoin
  /// 모집이 마감됐어요 (비활성)
  case recruitClosed
  case submitReport
  case writeReview
  case editReview
  /// 크루장이 차단해 신청할 수 없음 (비활성)
  case blocked
}

extension CrewDetailBottomActionType {
  /// - Parameter isCancelRecord: 내 크루 취소/환불 카드에서 들어온 상세. 기록을 보는 화면이라 버튼이 없다.
  init(status: CrewMemberDisplayStatusType, schedule: CrewSchedule, isCancelRecord: Bool = false) {
    self = Self.resolve(status: status, schedule: schedule, isCancelRecord: isCancelRecord)
  }

  private static func resolve(
    status: CrewMemberDisplayStatusType,
    schedule: CrewSchedule,
    isCancelRecord: Bool
  ) -> CrewDetailBottomActionType {
    let viewer = schedule.viewer
    // 크루장은 자기 크루에 참가 신청하지 않는다.
    if viewer?.role == .leader {
      return .none
    }
    switch status {
    case .upcoming:
      return viewer?.isOpenAlarmed == true ? .openAlarmOn : .openAlarm
    case .recruiting:
      return viewer?.isBlockedByLeader == true ? .blocked : .apply
    case .seatFull:
      return .seatFull
    case .pendingPayment:
      return .payOrCancelApply
    case .confirmed:
      return .cancelJoin
    case .recruitClosed:
      return .recruitClosed
    case .completed:
      // 참가하지 않은 사람은 완료된 임장을 보기만 한다.
      guard viewer?.match != nil else { return .none }
      if viewer?.myReports.isEmpty ?? true {
        return .submitReport
      }
      return viewer?.isReviewWritten == true ? .editReview : .writeReview
    case .success, .failed, .cancelled:
      return .none
    case .cancelledByMe, .paymentExpired:
      guard !isCancelRecord else { return .none }
      // 취소한 뒤에도 모집 중이면 다시 신청할 수 있어, 신청이 없는 사람과 같은 버튼을 보여준다.
      let statusWithoutMatch = CrewMemberDisplayStatusType(
        scheduleStatus: schedule.status,
        remainingSeats: schedule.remainingSeats,
        matchStatus: nil,
        cancelReasonCode: nil
      )
      return resolve(status: statusWithoutMatch, schedule: schedule, isCancelRecord: false)
    }
  }
}

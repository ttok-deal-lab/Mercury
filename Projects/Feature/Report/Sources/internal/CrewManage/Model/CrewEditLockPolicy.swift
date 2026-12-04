//
//  CrewEditLockPolicy.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import UIComponent

/// 모집 글 수정 잠금 (E6-3). 임장 전날 0시(한국 시간)부터는 운영팀 문의로만 바꿀 수 있고, 서버도 400 으로 막는다.
enum CrewEditLockPolicy {

  /// 잠기는 시각 = 임장일 전날 0시
  static func lockedAt(meetingStartAt: Date) -> Date {
    let calendar = CrewFormat.calendar
    let meetingDay = calendar.startOfDay(for: meetingStartAt)
    return calendar.date(byAdding: .day, value: -1, to: meetingDay) ?? meetingDay
  }

  static func isLocked(meetingStartAt: Date?, now: Date = Date()) -> Bool {
    guard let meetingStartAt else { return false }
    return now >= lockedAt(meetingStartAt: meetingStartAt)
  }

  /// '지금은 수정할 수 없어요' 팝업
  static func presentAlert() {
    MercuryAlert.shared.present(
      type: .confirmable(
        information: AlertConfirmInformation(
          title: L10n.crewManageLockTitle,
          description: L10n.crewManageLockDesc,
          confirmButtonTitle: L10n.commonConfirm,
          onConfirm: { }
        )
      )
    )
  }
}

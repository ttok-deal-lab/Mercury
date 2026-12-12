//
//  Notification.Name+Crew.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

extension Notification.Name {
  /// 참가나 신청을 취소함. 내 크루가 목록을 다시 받고 취소/환불 칩으로 바꾼다.
  static let crewMatchDidCancel = Notification.Name("crewMatchDidCancel")
  /// 크루장 보고서 결제를 마침 (object: 보고서 ID). 미리보기에서 결제로 바꿔 끼우면 아래 화면이 다시 나타나는 신호가 빠질 수 있어 따로 알린다.
  static let crewReportDidPurchase = Notification.Name("crewReportDidPurchase")
  /// 크루장이 모집을 취소했다 (E6-3). 크루장 센터가 '취소' 칩으로 바꿔 다시 받는다.
  static let crewScheduleDidCancel = Notification.Name("crewScheduleDidCancel")
}

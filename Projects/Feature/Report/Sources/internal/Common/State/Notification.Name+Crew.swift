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
}

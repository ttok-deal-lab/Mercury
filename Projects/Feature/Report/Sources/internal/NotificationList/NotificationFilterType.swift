//
//  NotificationFilterType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain
import UIComponent

/// 알림(C10) 구분 칩. 전체는 댓글 같은 그 밖의 알림까지 모두 보인다.
enum NotificationFilterType: CaseIterable {
  case all
  case crew
  case interest

  var title: String {
    switch self {
    case .all: L10n.reportFilterAll
    case .crew: L10n.reportTitle
    case .interest: L10n.crewNotificationFilterInterest
    }
  }

  func includes(_ notification: UserNotification) -> Bool {
    switch self {
    case .all: true
    case .crew: notification.category == .crew
    case .interest: notification.category == .interest
    }
  }
}

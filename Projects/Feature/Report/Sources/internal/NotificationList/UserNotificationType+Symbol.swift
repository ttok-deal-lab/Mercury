//
//  UserNotificationType+Symbol.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

extension UserNotificationType {
  /// 알림 행 왼쪽 원 안의 아이콘 (시스템 기호). 피그마 C10 의 아이콘 종류를 따른다.
  var symbolName: String {
    switch self {
    case .crewMatchConfirmed, .crewMatchApplied:
      "checkmark"
    case .crewNoticePosted, .crewScheduleChanged:
      "megaphone"
    case .crewRecruitClosed, .crewRecruitOpened:
      "flag"
    case .crewLeaderReportUploaded, .crewReportPurchased, .crewScheduleCompleted:
      "doc.text"
    case .crewRecruitFailed, .crewScheduleCancelled, .crewScheduleCancelledByOperator, .crewMatchCancelled, .crewMatchExpired:
      "creditcard"
    case .crewMeetingReminder:
      "clock"
    case .crewRewardGranted, .pointExpiring:
      "p.circle"
    case .crewComment, .crewCommentReply, .comment, .reComment:
      "bubble.left"
    case .crewLeaderApproved, .crewLeaderRejected:
      "checkmark.seal"
    case .favoriteSales, .favoriteRegion:
      "heart"
    case .initial, .follow:
      "bell"
    }
  }
}

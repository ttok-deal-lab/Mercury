//
//  UserNotificationType.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public enum UserNotificationType: String, Sendable, CaseIterable {
  case initial = "INIT"
  case comment = "COMMENT"
  case reComment = "RE_COMMENT"
  case follow = "FOLLOW"
  case favoriteRegion = "FAVORITE_REGION"
  case favoriteSales = "FAVORITE_SALES"
  case crewLeaderApproved = "CREW_LEADER_APPROVED"
  case crewLeaderRejected = "CREW_LEADER_REJECTED"
  case crewMatchApplied = "CREW_MATCH_APPLIED"
  case crewMatchCancelled = "CREW_MATCH_CANCELLED"
  case crewScheduleCancelled = "CREW_SCHEDULE_CANCELLED"
  case crewScheduleCompleted = "CREW_SCHEDULE_COMPLETED"
  case crewComment = "CREW_COMMENT"
  case crewCommentReply = "CREW_COMMENT_REPLY"
  case crewLeaderReportUploaded = "CREW_LEADER_REPORT_UPLOADED"
  case crewRecruitClosed = "CREW_RECRUIT_CLOSED"
  case crewRecruitFailed = "CREW_RECRUIT_FAILED"
  case crewScheduleChanged = "CREW_SCHEDULE_CHANGED"
  case crewRewardGranted = "CREW_REWARD_GRANTED"
  case crewReportPurchased = "CREW_REPORT_PURCHASED"
  case crewMeetingReminder = "CREW_MEETING_REMINDER"
  case crewMatchConfirmed = "CREW_MATCH_CONFIRMED"
  case crewMatchExpired = "CREW_MATCH_EXPIRED"
  case crewNoticePosted = "CREW_NOTICE_POSTED"
  case crewRecruitOpened = "CREW_RECRUIT_OPENED"
  case crewScheduleCancelledByOperator = "CREW_SCHEDULE_CANCELLED_BY_OPERATOR"
  case pointExpiring = "POINT_EXPIRING"

  public var category: UserNotificationCategoryType {
    switch self {
    case .favoriteRegion, .favoriteSales:
      return .interest
    case .initial, .comment, .reComment, .follow:
      return .other
    case .crewLeaderApproved, .crewLeaderRejected, .crewMatchApplied, .crewMatchCancelled, .crewScheduleCancelled,
         .crewScheduleCompleted, .crewComment, .crewCommentReply, .crewLeaderReportUploaded, .crewRecruitClosed,
         .crewRecruitFailed, .crewScheduleChanged, .crewRewardGranted, .crewReportPurchased, .crewMeetingReminder,
         .crewMatchConfirmed, .crewMatchExpired, .crewNoticePosted, .crewRecruitOpened,
         .crewScheduleCancelledByOperator, .pointExpiring:
      return .crew
    }
  }
}

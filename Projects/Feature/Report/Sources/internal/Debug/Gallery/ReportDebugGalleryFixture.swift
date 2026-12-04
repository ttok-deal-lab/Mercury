//
//  ReportDebugGalleryFixture.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

#if DEBUG
import Foundation

import Domain

/// 견본 화면의 고정 입력값. 와이어프레임 기준일 2026.10.19(월) 에 맞춘다.
enum ReportDebugGalleryFixture {
  static let now = date(2026, 10, 19, 9, 0)

  static func date(_ year: Int, _ month: Int, _ day: Int, _ hour: Int = 0, _ minute: Int = 0, _ second: Int = 0) -> Date {
    let components = DateComponents(year: year, month: month, day: day, hour: hour, minute: minute, second: second)
    return CrewFormat.calendar.date(from: components) ?? Date()
  }

  static func schedule(
    status: CrewScheduleStatusType,
    remainingSeats: Int = 6,
    matchStatus: CrewMatchStatusType? = nil,
    cancelReasonCode: CrewMatchCancelReasonCodeType? = nil,
    role: CrewViewerRoleType = .guest,
    isBlockedByLeader: Bool = false
  ) -> CrewSchedule {
    let match = matchStatus.map {
      CrewViewerMatch(
        matchId: 1,
        status: $0,
        participantCount: 1,
        paymentDueAt: $0 == .pendingPayment ? now.addingTimeInterval(29 * 60 + 41) : nil,
        cancelReasonCode: cancelReasonCode
      )
    }
    return CrewSchedule(
      id: 1,
      crewLeaderUserId: 9,
      title: "봉천동 아파트 3곳 같이 임장해요",
      description: nil,
      status: status,
      province: "서울특별시",
      city: "관악구",
      district: "봉천동",
      meetingStartAt: date(2026, 10, 25, 10, 0),
      meetingEndAt: date(2026, 10, 25, 13, 0),
      maxParticipants: 10,
      currentParticipants: 10 - remainingSeats,
      requiredParticipants: 5,
      remainingSeats: remainingSeats,
      cost: 30_000,
      recruitStartAt: status == .upcoming ? date(2026, 10, 21, 0, 0) : date(2026, 10, 12, 0, 0),
      recruitEndAt: date(2026, 10, 23, 0, 0),
      propertyIds: [1, 2, 3],
      meetingPlace: nil,
      operationNotice: nil,
      viewer: CrewScheduleViewer(
        role: match == nil ? role : .member,
        match: match,
        isOpenAlarmed: false,
        myReports: [],
        isReviewWritten: false,
        reviewId: nil,
        isBlockedByLeader: isBlockedByLeader
      )
    )
  }
}
#endif

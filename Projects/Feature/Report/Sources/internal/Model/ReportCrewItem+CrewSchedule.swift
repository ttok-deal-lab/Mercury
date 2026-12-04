//
//  ReportCrewItem+CrewSchedule.swift
//  Report
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

import Domain

extension ReportCrewItem {
  init(schedule: CrewSchedule, now: Date = Date()) {
    let status = ReportCrewStatusType(schedule.status)
    self.init(
      id: schedule.id,
      title: schedule.title,
      status: status,
      countdown: CrewCountdownType(status: status, schedule: schedule, now: now),
      cost: schedule.cost,
      meetingStartAt: schedule.meetingStartAt,
      regionName: [schedule.city, schedule.district].filter { !$0.isEmpty }.joined(separator: " "),
      propertyCount: schedule.propertyCount,
      hasTargetNote: schedule.targetNote != nil,
      currentCount: schedule.currentParticipants,
      capacity: schedule.maxParticipants,
      remainingSeats: schedule.remainingSeats,
      requiredCount: schedule.requiredParticipants,
      leaderName: schedule.leader?.leaderName,
      // 리뷰가 없으면 평점 대신 '신규' 로 보여준다.
      leaderRating: schedule.leader.flatMap { $0.reviewCount > 0 ? $0.averageRating : nil }
    )
  }
}

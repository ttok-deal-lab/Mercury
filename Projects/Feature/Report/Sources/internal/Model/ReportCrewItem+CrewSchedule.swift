//
//  ReportCrewItem+CrewSchedule.swift
//  Report
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

import Domain

extension ReportCrewItem {
  init(schedule: CrewSchedule, now: Date = Date(), calendar: Calendar = .current) {
    let status = ReportCrewStatusType(schedule.status)
    let countdownTarget: Date? = switch status {
    case .upcoming: schedule.recruitStartAt
    case .recruiting: schedule.recruitEndAt
    case .success: schedule.meetingStartAt
    case .draft, .completed, .failed, .cancelled: nil
    }
    let countdownDays = countdownTarget.map { target in
      max(calendar.dateComponents([.day], from: calendar.startOfDay(for: now), to: calendar.startOfDay(for: target)).day ?? 0, 0)
    }
    self.init(
      id: schedule.id,
      title: schedule.title,
      status: status,
      countdownDays: countdownDays,
      cost: schedule.cost,
      meetingStartAt: schedule.meetingStartAt,
      regionName: [schedule.city, schedule.district].filter { !$0.isEmpty }.joined(separator: " "),
      propertyCount: schedule.propertyCount,
      currentCount: schedule.currentParticipants,
      capacity: schedule.maxParticipants,
      requiredCount: schedule.requiredParticipants,
      leaderName: schedule.leader?.leaderName,
      // 리뷰가 없으면 평점 대신 '신규' 로 보여준다.
      leaderRating: schedule.leader.flatMap { $0.reviewCount > 0 ? $0.averageRating : nil }
    )
  }
}

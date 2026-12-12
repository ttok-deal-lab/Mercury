//
//  SampleCrewMyCrewFixture.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 내 크루(C1, C2-1~C2-3)의 샘플. 와이어프레임의 카드를 그대로 옮겼다.
/// 카드의 신청 ID 는 결제, 참가 취소, 취소된 크루 상세 샘플과 이어지게 맞췄다.
/// 실행 인자 `-myCrewEmpty YES` 거나 크루장도 크루원도 아닌 사용자로 보면 참여한 크루가 없다 (임장크루 탭 참여 전 A1).
enum SampleCrewMyCrewFixture {
  private static var isEmpty: Bool {
    UserDefaults.standard.bool(forKey: "myCrewEmpty") || SampleViewerFixture.isNeitherLeaderNorMember
  }

  static func matches(tab: CrewMatchTabType?) -> [CrewMatch] {
    guard !isEmpty else { return [] }
    switch tab {
    case .inProgress: return inProgress
    case .completed: return completed
    case .cancelled: return cancelled
    case .none: return inProgress + completed + cancelled
    }
  }

  static var summary: CrewMatchSummary {
    guard !isEmpty else {
      return CrewMatchSummary(inProgressCount: 0, first: nil, completedCount: 0, myReportCount: 0, leaderReportCount: 0)
    }
    return CrewMatchSummary(
      inProgressCount: inProgress.count,
      first: inProgress.first,
      completedCount: completed.count,
      myReportCount: 1,
      leaderReportCount: 2
    )
  }

  // MARK: - private property

  /// 결제 대기(사당역, 결제 샘플 9532) / 참가 확정(봉천동, 참가 취소 샘플 1) / 성사(봉천역, C3 샘플)
  private static var inProgress: [CrewMatch] {
    var matches: [CrewMatch] = []
    if let pending = SampleCrewJoinFixture.match(id: SampleCrewJoinFixture.payAllPointMatchID, isPaid: false) {
      matches.append(pending)
    }
    if let confirmed = SampleCrewDetailFixture.schedule(id: SampleCrewDetailFixture.confirmedID) {
      matches.append(CrewMatch(id: 1, crewScheduleId: confirmed.id, crewLeaderUserId: confirmed.crewLeaderUserId, participantCount: 1, status: .confirmed, cost: confirmed.cost, schedule: confirmed))
    }
    if let success = SampleCrewMemberFixture.schedule(id: SampleCrewMemberFixture.successID) {
      matches.append(CrewMatch(id: SampleCrewMemberFixture.successID, crewScheduleId: success.id, crewLeaderUserId: success.crewLeaderUserId, participantCount: 1, status: .confirmed, cost: success.cost, schedule: success))
    }
    return matches
  }

  /// 보고서 안 냄(크루장 보고서, 크루원 보고서 3개) / 냄(리워드 적립, 리뷰 씀) / 안 냄(리뷰 씀)
  private static var completed: [CrewMatch] {
    [
      completedMatch(9551, title: "봉천 두산과 우성 아파트 비교 임장", district: "봉천동", daysAgo: 55, cost: 20_000, isReportSubmitted: false, isReviewWritten: false, leaderReportCount: 1, memberReportCount: 3),
      completedMatch(9552, title: "신림 소형 아파트와 빌라 임장", district: "신림동", daysAgo: 69, cost: 15_000, isReportSubmitted: true, isReviewWritten: true, leaderReportCount: 1, memberReportCount: 2),
      completedMatch(9553, title: "서울대입구역 오피스텔 임장", district: "봉천동", daysAgo: 76, cost: 15_000, isReportSubmitted: false, isReviewWritten: true, leaderReportCount: 0, memberReportCount: 0)
    ]
  }

  /// 미성사(금액과 포인트 환불) / 내가 취소(50%) / 크루 취소(100%)
  private static var cancelled: [CrewMatch] {
    [SampleCrewMemberFixture.failedID, SampleCrewMemberFixture.cancelledByMeID, SampleCrewMemberFixture.leaderCancelledID]
      .compactMap(SampleCrewMemberFixture.match(id:))
  }

  // MARK: - private method

  private static func completedMatch(
    _ id: Int,
    title: String,
    district: String,
    daysAgo: Int,
    cost: Int,
    isReportSubmitted: Bool,
    isReviewWritten: Bool,
    leaderReportCount: Int,
    memberReportCount: Int
  ) -> CrewMatch {
    let schedule = SampleCrewFixture.schedule(
      id: id,
      title: title,
      status: .completed,
      city: "관악구",
      district: district,
      meetingInDays: -daysAgo,
      startHour: 14,
      endHour: 16,
      capacity: 8,
      current: 6,
      cost: cost,
      recruitStartInDays: -daysAgo - 20,
      deadlineInDays: -daysAgo - 5,
      propertyCount: 2,
      leader: SampleCrewFixture.bongcheonKing
    )
    return CrewMatch(
      id: id,
      crewScheduleId: id,
      crewLeaderUserId: schedule.crewLeaderUserId,
      participantCount: 1,
      status: .completed,
      cost: cost,
      schedule: schedule,
      isReportSubmitted: isReportSubmitted,
      isRewardGranted: isReportSubmitted,
      isReviewWritten: isReviewWritten,
      reviewId: isReviewWritten ? id : nil,
      leaderReportCount: leaderReportCount,
      memberReportCount: memberReportCount
    )
  }
}

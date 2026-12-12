//
//  SampleCrewManageFixture.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 모집 관리(E6) 샘플. 피그마 E6-1, E6-2, E6-8 의 크루와 크루원을 오늘 기준 날짜로 옮겼다.
/// 크루장 센터(D4)의 크루처럼 따로 크루원을 두지 않은 크루는 크루원 수에 맞춰 만들어 준다.
enum SampleCrewManageFixture {
  /// E6-1 모집중 (마감 D-3, 결제 대기 1명, 취소 1명, 크루장 공지 1)
  static let recruitingID = 9601
  /// E6-2 성사, 임장 D-day (임장 시작이 지나 '임장 완료 처리' 가 켜진다)
  static let successID = 9602
  /// E6-8 크루장이 취소한 크루 (크루원 2명 전액 환불)
  static let cancelledID = 9603
  /// 모집예정: 모집 글 수정에서 모든 항목을 고칠 수 있다 (.all)
  static let upcomingID = 9604
  /// 모집 중이고 임장이 내일: 수정 잠금 팝업 (E6-3)
  static let lockedID = 9605
  /// 미성사 (E6-8 과 같은 화면, 라벨만 다르다)
  static let failedID = 9606

  static var schedules: [CrewSchedule] {
    let leader = SampleCrewFixture.bongcheonKing
    // 성사 크루는 지금보다 1시간 앞에 시작한 오늘 임장으로 둔다 (D-day, 완료 처리 가능).
    let calendar = Calendar(identifier: .gregorian)
    let hour = max(calendar.component(.hour, from: Date()) - 1, 0)
    return [
      schedule(
        id: recruitingID, title: "봉천동 아파트 3곳 같이 임장해요", status: .recruiting, district: "봉천동",
        meetingStartAt: SampleCrewFixture.day(6, hour: 10), meetingEndAt: SampleCrewFixture.day(6, hour: 13),
        capacity: 10, current: 5, pending: 1, cost: 30_000, deadlineInDays: 3, propertyIDs: [7001, 7002, 7004],
        meetingPlace: "봉천역 2번 출구 앞", notice: "편한 신발, 보조배터리", leader: leader
      ),
      schedule(
        id: successID, title: "봉천역 소형 아파트 퇴근길 임장", status: .closed, district: "봉천동",
        meetingStartAt: SampleCrewFixture.day(0, hour: hour), meetingEndAt: SampleCrewFixture.day(0, hour: hour + 2),
        capacity: 8, current: 6, cost: 10_000, deadlineInDays: -3, propertyIDs: [7001, 7004],
        meetingPlace: "봉천역 2번 출구 앞", notice: "편한 신발", leader: leader,
        closedAt: SampleCrewFixture.deadline(-3)
      ),
      schedule(
        id: cancelledID, title: "봉천역 신축 아파트 저녁 임장", status: .cancelled, district: "봉천동",
        meetingStartAt: SampleCrewFixture.day(3, hour: 19), meetingEndAt: SampleCrewFixture.day(3, hour: 21),
        capacity: 6, current: 0, cost: 15_000, deadlineInDays: 0, propertyIDs: [7005, 7007],
        meetingPlace: "봉천역 1번 출구 앞", notice: nil, leader: leader,
        cancelledAt: SampleCrewFixture.day(-3, hour: 14), cancelledBy: .leader
      ),
      schedule(
        id: upcomingID, title: "상도동 빌라 3곳 같이 임장해요", status: .upcoming, city: "동작구", district: "상도동",
        meetingStartAt: SampleCrewFixture.day(20, hour: 10), meetingEndAt: SampleCrewFixture.day(20, hour: 13),
        capacity: 8, current: 0, cost: 20_000, recruitStartInDays: 2, deadlineInDays: 12, propertyIDs: [7009, 7010, 7011],
        meetingPlace: "상도역 1번 출구 앞", notice: "편한 신발", leader: leader
      ),
      schedule(
        id: lockedID, title: "신림동 골목 상권 답사", status: .recruiting, district: "신림동",
        meetingStartAt: SampleCrewFixture.day(1, hour: 10), meetingEndAt: SampleCrewFixture.day(1, hour: 12),
        capacity: 6, current: 3, cost: 10_000, deadlineInDays: 0, propertyIDs: [],
        meetingPlace: "신림역 3번 출구 앞", notice: nil, leader: leader
      ),
      schedule(
        id: failedID, title: "봉천동 빌라 경매 기초 임장", status: .failed, district: "봉천동",
        meetingStartAt: SampleCrewFixture.day(2, hour: 10), meetingEndAt: SampleCrewFixture.day(2, hour: 12),
        capacity: 8, current: 0, cost: 20_000, deadlineInDays: -1, propertyIDs: [7002, 7005],
        meetingPlace: nil, notice: nil, leader: leader,
        closedAt: SampleCrewFixture.deadline(-1)
      )
    ]
  }

  /// 피그마 크루원 (신청순). 없으면 nil
  static func members(scheduleID: Int) -> [CrewMatch]? {
    switch scheduleID {
    case recruitingID:
      return [
        match(1, scheduleID, "신림러", 2, .confirmed, cost: 60_000, paidDaysAgo: 5),
        match(2, scheduleID, "흑석러버", 2, .confirmed, cost: 60_000, paidDaysAgo: 4),
        match(3, scheduleID, "민달팽이", 1, .pendingPayment, cost: 30_000, paymentDueIn: 12 * 60 + 3),
        match(4, scheduleID, "해리", 1, .confirmed, cost: 30_000, paidDaysAgo: 0),
        match(5, scheduleID, "관악새내기", 1, .cancelledByUser, cost: 30_000, paidDaysAgo: 4, cancelledDaysAgo: 3, reason: .user)
      ]
    case successID:
      return [
        match(1, scheduleID, "신림러", 1, .confirmed, cost: 10_000, paidDaysAgo: 9),
        match(2, scheduleID, "흑석러버", 2, .confirmed, cost: 20_000, paidDaysAgo: 8),
        match(3, scheduleID, "관악새내기", 1, .confirmed, cost: 10_000, paidDaysAgo: 7),
        match(4, scheduleID, "해리", 2, .confirmed, cost: 20_000, paidDaysAgo: 5)
      ]
    case cancelledID:
      return [
        match(1, scheduleID, "신림러", 1, .cancelledByLeader, cost: 15_000, paidDaysAgo: 6, cancelledDaysAgo: 3, reason: .scheduleCancelled, refunded: true),
        match(2, scheduleID, "관악새내기", 1, .cancelledByLeader, cost: 15_000, paidDaysAgo: 5, cancelledDaysAgo: 3, reason: .scheduleCancelled, refunded: true)
      ]
    case failedID:
      return [
        match(1, scheduleID, "사당러", 1, .cancelledBySystem, cost: 20_000, paidDaysAgo: 6, cancelledDaysAgo: 1, reason: .recruitFailed, refunded: true),
        match(2, scheduleID, "해리", 2, .cancelledBySystem, cost: 40_000, paidDaysAgo: 4, cancelledDaysAgo: 1, reason: .recruitFailed, refunded: true)
      ]
    case upcomingID:
      return []
    default:
      return nil
    }
  }

  /// 피그마 E6-1 공지. 없으면 nil
  static func notices(scheduleID: Int) -> [CrewScheduleNotice]? {
    switch scheduleID {
    case recruitingID:
      return [notice(1, scheduleID, content: "우천 시에도 진행해요. 우산 챙겨주세요.", authorType: .leader, hoursAgo: 26)]
    case successID:
      // 크루장이 보는 공지 전체(C3-1): 피그마 C3-1 과 같은 자동 공지 2건 사이에 크루장 공지 2건
      return [
        notice(4, scheduleID, content: "모임 장소가 봉천역 3번 출구에서 2번 출구 앞으로 바뀌었어요.", authorType: .system, hoursAgo: 1),
        notice(3, scheduleID, content: "주차는 봉천역 공영주차장을 이용해 주세요.", authorType: .leader, hoursAgo: 5),
        notice(2, scheduleID, content: "우천 시에도 진행해요. 우산 챙겨주세요.", authorType: .leader, hoursAgo: 26),
        notice(1, scheduleID, content: "임장 시간이 10:00에서 19:00으로 바뀌었어요.", authorType: .system, hoursAgo: 24 * 8)
      ]
    case cancelledID, upcomingID, lockedID, failedID:
      return []
    default:
      return nil
    }
  }

  /// 크루원을 따로 두지 않은 크루: 확정 인원과 결제 대기 수에 맞춰 만든다. 취소, 미성사 크루는 확정 인원만큼 환불한 크루원
  static func generatedMembers(for schedule: CrewSchedule) -> [CrewMatch] {
    let names = ["신림러", "흑석러버", "해리", "사당러", "상도부엉이", "관악새내기", "노량진새내기", "봉천동주민"]
    var result: [CrewMatch] = []
    var remaining = max(schedule.currentParticipants, 0)
    var index = 0
    while remaining > 0 {
      let count = min(remaining, index.isMultiple(of: 2) ? 2 : 1)
      let name = names[index % names.count]
      switch schedule.status {
      case .cancelled, .failed:
        let reason: CrewMatchCancelReasonCodeType = schedule.status == .failed ? .recruitFailed : .scheduleCancelled
        result.append(match(index + 1, schedule.id, name, count, .cancelledBySystem, cost: schedule.cost * count, paidDaysAgo: 6, cancelledDaysAgo: 2, reason: reason, refunded: true))
      case .completed:
        result.append(match(index + 1, schedule.id, name, count, .completed, cost: schedule.cost * count, paidDaysAgo: 20))
      default:
        result.append(match(index + 1, schedule.id, name, count, .confirmed, cost: schedule.cost * count, paidDaysAgo: max(5 - index, 0)))
      }
      remaining -= count
      index += 1
    }
    for pending in 0..<max(schedule.pendingParticipants, 0) {
      index += 1
      result.append(match(index, schedule.id, names[index % names.count], 1, .pendingPayment, cost: schedule.cost, paymentDueIn: TimeInterval(20 * 60 - pending * 60)))
    }
    return result
  }

  static func match(
    _ id: Int,
    _ scheduleID: Int,
    _ name: String,
    _ count: Int,
    _ status: CrewMatchStatusType,
    cost: Int,
    paidDaysAgo: Int? = nil,
    paymentDueIn: TimeInterval? = nil,
    cancelledDaysAgo: Int? = nil,
    reason: CrewMatchCancelReasonCodeType? = nil,
    refunded: Bool = false
  ) -> CrewMatch {
    let cancelledAt = cancelledDaysAgo.map { SampleCrewFixture.day(-$0, hour: 14) }
    return CrewMatch(
      id: scheduleID * 100 + id,
      crewScheduleId: scheduleID,
      crewLeaderUserId: SampleCrewFixture.bongcheonKing.crewLeaderUserId,
      participantCount: count,
      status: status,
      cost: cost,
      cancelReasonCode: reason,
      paymentDueAt: paymentDueIn.map { Date().addingTimeInterval($0) },
      refund: refunded ? CrewMatchRefund(amount: cost, returnPoint: 0, rate: 100, refundedAt: cancelledAt) : nil,
      nickname: name,
      paidAt: paidDaysAgo.map { SampleCrewFixture.day(-$0, hour: 11) },
      cancelledAt: cancelledAt,
      createdAt: paidDaysAgo.map { SampleCrewFixture.day(-$0, hour: 10) } ?? Date()
    )
  }

  static func notice(
    _ id: Int,
    _ scheduleID: Int,
    content: String,
    authorType: CrewNoticeAuthorType,
    hoursAgo: Double
  ) -> CrewScheduleNotice {
    let createdAt = Date().addingTimeInterval(-hoursAgo * 3600)
    return CrewScheduleNotice(
      id: scheduleID * 100 + id,
      crewScheduleId: scheduleID,
      authorType: authorType,
      authorName: authorType == .leader ? SampleCrewFixture.bongcheonKing.leaderName : nil,
      content: content,
      createdAt: createdAt,
      updatedAt: createdAt
    )
  }

  // MARK: - private method

  private static func schedule(
    id: Int,
    title: String,
    status: CrewScheduleStatusType,
    city: String = "관악구",
    district: String,
    meetingStartAt: Date,
    meetingEndAt: Date,
    capacity: Int,
    current: Int,
    pending: Int = 0,
    cost: Int,
    recruitStartInDays: Int = -7,
    deadlineInDays: Int,
    propertyIDs: [Int],
    meetingPlace: String?,
    notice: String?,
    leader: CrewLeaderSummary,
    closedAt: Date? = nil,
    cancelledAt: Date? = nil,
    cancelledBy: CrewCancelledByType? = nil
  ) -> CrewSchedule {
    CrewSchedule(
      id: id,
      crewLeaderUserId: leader.crewLeaderUserId,
      title: title,
      description: "봉천동 일대 아파트를 같이 둘러보고 시세와 입지를 비교해요.",
      status: status,
      province: "서울특별시",
      city: city,
      district: district,
      meetingStartAt: meetingStartAt,
      meetingEndAt: meetingEndAt,
      maxParticipants: capacity,
      currentParticipants: current,
      pendingParticipants: pending,
      requiredParticipants: (capacity + 1) / 2,
      cost: cost,
      recruitStartAt: SampleCrewFixture.day(recruitStartInDays),
      recruitEndAt: SampleCrewFixture.deadline(deadlineInDays),
      analysisTopics: [.price, .commercial],
      targetNote: propertyIDs.isEmpty ? "신림역 주변 골목 상권" : nil,
      propertyIds: propertyIDs,
      properties: propertyIDs.enumerated().compactMap { index, propertyID in
        SampleCrewCreateFixture.property(id: propertyID).map { SampleCrewCreateFixture.crewProperty($0, order: index + 1) }
      },
      leader: leader,
      meetingPlace: meetingPlace,
      operationNotice: notice,
      viewer: SampleCrewDetailFixture.viewer(role: .leader),
      publishedAt: SampleCrewFixture.day(recruitStartInDays),
      closedAt: closedAt,
      cancelledAt: cancelledAt,
      cancelledBy: cancelledBy
    )
  }
}

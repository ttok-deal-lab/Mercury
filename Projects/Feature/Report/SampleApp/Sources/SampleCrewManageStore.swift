//
//  SampleCrewManageStore.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 모집 관리(E6)에서 바꾼 크루, 크루원, 공지를 샘플앱이 켜져 있는 동안 기억한다.
/// 서버 규칙을 흉내 낸다: 수정은 임장 전날 0시부터 400, 취소는 모집예정·모집 중·성사만, 완료는 성사이고 임장 시작 뒤에만.
final class SampleCrewManageStore: @unchecked Sendable {
  static let shared = SampleCrewManageStore()

  private var schedules: [Int: CrewSchedule]
  private var members: [Int: [CrewMatch]] = [:]
  private var notices: [Int: [CrewScheduleNotice]] = [:]
  private var nextNoticeID = 1

  private init() {
    schedules = Dictionary(uniqueKeysWithValues: SampleCrewManageFixture.schedules.map { ($0.id, $0) })
  }

  // MARK: - 크루

  /// 모집 관리 샘플 크루와 여기서 바꾼 크루. 그 밖은 nil
  func schedule(id: Int) -> CrewSchedule? {
    schedules[id]
  }

  /// 게시한 크루만 바꾼다 (작성 중은 nil 을 돌려줘 크루 만들기 쪽이 처리한다).
  func update(scheduleID: Int, draft: CrewScheduleDraft, scope: CrewScheduleEditScopeType, base: CrewSchedule?) throws -> CrewSchedule? {
    guard let current = resolve(scheduleID, base: base), current.status != .draft else { return nil }
    guard current.status == .upcoming || current.status == .recruiting, !Self.isLocked(current) else {
      throw CrewServerError(code: .unknown, statusCode: 400)
    }
    let updated = Self.rebuilt(current, draft: draft, scope: scope)
    schedules[scheduleID] = updated
    // 서버는 임장일, 시간, 모임 장소, 준비사항이 바뀌면 자동 공지를 올린다.
    appendNotice(scheduleID: scheduleID, content: "모집 글의 임장 정보가 바뀌었어요. 다시 확인해 주세요.", authorType: .system)
    return updated
  }

  func cancel(scheduleID: Int, base: CrewSchedule?) throws -> CrewSchedule {
    guard let current = resolve(scheduleID, base: base),
          current.status == .upcoming || current.status == .recruiting || current.status == .closed else {
      throw CrewServerError(code: .unknown, statusCode: 400)
    }
    let now = Date()
    let list = currentMembers(scheduleID, schedule: current)
    let confirmedCount = list.filter { $0.status == .confirmed }.reduce(0) { $0 + $1.participantCount }
    // 확정 크루원은 전액 환불, 결제 대기 신청은 함께 취소
    members[scheduleID] = list.map { match in
      switch match.status {
      case .confirmed:
        return Self.copy(match, status: .cancelledByLeader, reason: .scheduleCancelled, cancelledAt: now, refunded: true)
      case .pendingPayment:
        return Self.copy(match, status: .cancelledBySystem, reason: .scheduleCancelled, cancelledAt: now, refunded: false)
      default:
        return match
      }
    }
    let cancelled = Self.rebuilt(
      current, status: .cancelled, currentParticipants: confirmedCount, pendingParticipants: 0,
      cancelledAt: now, cancelledBy: .leader
    )
    schedules[scheduleID] = cancelled
    return cancelled
  }

  func complete(scheduleID: Int, base: CrewSchedule?) throws -> CrewSchedule {
    guard let current = resolve(scheduleID, base: base), current.status == .closed,
          Date() >= (current.meetingStartAt ?? .distantFuture) else {
      throw CrewServerError(code: .unknown, statusCode: 400)
    }
    members[scheduleID] = currentMembers(scheduleID, schedule: current).map { match in
      match.status == .confirmed ? Self.copy(match, status: .completed) : match
    }
    let completed = Self.rebuilt(current, status: .completed, completedAt: Date())
    schedules[scheduleID] = completed
    return completed
  }

  // MARK: - 크루원

  func members(scheduleID: Int, filter: CrewLeaderMatchFilterType?, base: CrewSchedule?) -> CrewLeaderScheduleMatches {
    let schedule = resolve(scheduleID, base: base)
    let all = currentMembers(scheduleID, schedule: schedule)
    let sum: ([CrewMatch]) -> Int = { $0.reduce(0) { $0 + $1.participantCount } }
    let confirmed = all.filter { $0.status == .confirmed || $0.status == .completed }
    let pending = all.filter { $0.status == .pendingPayment }
    let cancelled = all.filter { !($0.status?.isParticipating ?? true) }
    let counts = CrewLeaderMatchCounts(total: sum(all), confirmed: sum(confirmed), pendingPayment: sum(pending), cancelled: sum(cancelled))
    let matches: [CrewMatch]
    switch filter {
    case .none: matches = all
    case .confirmed: matches = confirmed
    case .pendingPayment: matches = pending
    case .cancelled: matches = cancelled
    }
    return CrewLeaderScheduleMatches(matches: matches, counts: counts)
  }

  // MARK: - 공지

  /// 모집 관리 샘플 크루와 여기서 공지를 바꾼 크루. 그 밖은 nil (다른 샘플 공지를 쓴다)
  func notices(scheduleID: Int) -> [CrewScheduleNotice]? {
    notices[scheduleID] ?? SampleCrewManageFixture.notices(scheduleID: scheduleID)
  }

  func createNotice(scheduleID: Int, content: String, fallback: [CrewScheduleNotice]) -> CrewScheduleNotice {
    if notices[scheduleID] == nil {
      notices[scheduleID] = notices(scheduleID: scheduleID) ?? fallback
    }
    return appendNotice(scheduleID: scheduleID, content: content, authorType: .leader)
  }

  func updateNotice(scheduleID: Int, noticeID: Int, content: String, fallback: [CrewScheduleNotice]) throws -> CrewScheduleNotice {
    var list = notices(scheduleID: scheduleID) ?? fallback
    guard let index = list.firstIndex(where: { $0.id == noticeID }), list[index].authorType == .leader else {
      throw CrewServerError(code: .unknown, statusCode: 400)
    }
    let old = list[index]
    let updated = CrewScheduleNotice(
      id: old.id,
      crewScheduleId: old.crewScheduleId,
      authorType: old.authorType,
      authorName: old.authorName,
      content: content,
      createdAt: old.createdAt,
      updatedAt: Date()
    )
    list[index] = updated
    notices[scheduleID] = list
    return updated
  }

  func deleteNotice(scheduleID: Int, noticeID: Int, fallback: [CrewScheduleNotice]) {
    notices[scheduleID] = (notices(scheduleID: scheduleID) ?? fallback).filter { $0.id != noticeID }
  }

  // MARK: - private method

  private func resolve(_ id: Int, base: CrewSchedule?) -> CrewSchedule? {
    schedules[id] ?? base ?? SampleCrewFixture.publicSchedules.first { $0.id == id }
  }

  private func currentMembers(_ id: Int, schedule: CrewSchedule?) -> [CrewMatch] {
    if let stored = members[id] { return stored }
    let list = SampleCrewManageFixture.members(scheduleID: id) ?? schedule.map(SampleCrewManageFixture.generatedMembers) ?? []
    members[id] = list
    return list
  }

  @discardableResult
  private func appendNotice(scheduleID: Int, content: String, authorType: CrewNoticeAuthorType) -> CrewScheduleNotice {
    let notice = SampleCrewManageFixture.notice(90 + nextNoticeID, scheduleID, content: content, authorType: authorType, hoursAgo: 0)
    nextNoticeID += 1
    notices[scheduleID] = [notice] + (notices(scheduleID: scheduleID) ?? [])
    return notice
  }

  /// 임장 전날 0시부터 잠긴다 (한국 시간).
  private static func isLocked(_ schedule: CrewSchedule) -> Bool {
    guard let start = schedule.meetingStartAt else { return false }
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = TimeZone(identifier: "Asia/Seoul") ?? .current
    let meetingDay = calendar.startOfDay(for: start)
    let lockedAt = calendar.date(byAdding: .day, value: -1, to: meetingDay) ?? meetingDay
    return Date() >= lockedAt
  }

  private static func copy(
    _ match: CrewMatch,
    status: CrewMatchStatusType,
    reason: CrewMatchCancelReasonCodeType? = nil,
    cancelledAt: Date? = nil,
    refunded: Bool = false
  ) -> CrewMatch {
    CrewMatch(
      id: match.id,
      crewScheduleId: match.crewScheduleId,
      crewLeaderUserId: match.crewLeaderUserId,
      participantCount: match.participantCount,
      status: status,
      cost: match.cost,
      cancelReasonCode: reason ?? match.cancelReasonCode,
      paymentDueAt: status == .pendingPayment ? match.paymentDueAt : nil,
      refund: refunded ? CrewMatchRefund(amount: match.cost, returnPoint: 0, rate: 100, refundedAt: cancelledAt) : match.refund,
      nickname: match.nickname,
      paidAt: match.paidAt,
      cancelledAt: cancelledAt ?? match.cancelledAt,
      createdAt: match.createdAt
    )
  }

  /// 크루 값을 바꿔 새로 만든다. scope 가 .all 일 때만 제목, 지역, 정원, 참가비를 바꾼다.
  private static func rebuilt(
    _ schedule: CrewSchedule,
    draft: CrewScheduleDraft? = nil,
    scope: CrewScheduleEditScopeType = .meetingOnly,
    status: CrewScheduleStatusType? = nil,
    currentParticipants: Int? = nil,
    pendingParticipants: Int? = nil,
    completedAt: Date? = nil,
    cancelledAt: Date? = nil,
    cancelledBy: CrewCancelledByType? = nil
  ) -> CrewSchedule {
    let content = scope == .all ? draft : nil
    return CrewSchedule(
      id: schedule.id,
      crewLeaderUserId: schedule.crewLeaderUserId,
      title: content?.title ?? schedule.title,
      description: schedule.description,
      status: status ?? schedule.status,
      province: content?.province ?? schedule.province,
      city: content?.city ?? schedule.city,
      district: content?.district ?? schedule.district,
      meetingStartAt: draft?.startAt ?? schedule.meetingStartAt,
      meetingEndAt: draft?.endAt ?? schedule.meetingEndAt,
      maxParticipants: content?.maxParticipants ?? schedule.maxParticipants,
      currentParticipants: currentParticipants ?? schedule.currentParticipants,
      pendingParticipants: pendingParticipants ?? schedule.pendingParticipants,
      requiredParticipants: content.map { ($0.maxParticipants + 1) / 2 } ?? schedule.requiredParticipants,
      cost: content?.cost ?? schedule.cost,
      recruitStartAt: schedule.recruitStartAt,
      recruitEndAt: schedule.recruitEndAt,
      analysisTopics: schedule.analysisTopics,
      targetNote: schedule.targetNote,
      propertyIds: schedule.propertyIds,
      propertyCount: schedule.propertyCount,
      properties: schedule.properties,
      leader: schedule.leader,
      leaderIntro: schedule.leaderIntro,
      introTemplateId: schedule.introTemplateId,
      meetingPlace: draft == nil ? schedule.meetingPlace : draft?.meetingPlace,
      meetingPlaceAddress: draft == nil ? schedule.meetingPlaceAddress : draft?.meetingPlaceAddress,
      meetingPlaceLatitude: draft == nil ? schedule.meetingPlaceLatitude : draft?.meetingPlaceLatitude,
      meetingPlaceLongitude: draft == nil ? schedule.meetingPlaceLongitude : draft?.meetingPlaceLongitude,
      operationNotice: draft == nil ? schedule.operationNotice : draft?.operationNotice,
      latestNotice: schedule.latestNotice,
      viewer: schedule.viewer,
      publishedAt: schedule.publishedAt,
      closedAt: schedule.closedAt,
      completedAt: completedAt ?? schedule.completedAt,
      cancelledAt: cancelledAt ?? schedule.cancelledAt,
      cancelReason: schedule.cancelReason,
      cancelledBy: cancelledBy ?? schedule.cancelledBy
    )
  }
}

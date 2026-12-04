//
//  SampleCrewOperationUsecase.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 샘플앱용 CrewOperationUsecasable. 화면을 만드는 story 에서 필요한 응답을 채운다.
final class SampleCrewOperationUsecase: CrewOperationUsecasable, @unchecked Sendable {
  static let shared = SampleCrewOperationUsecase()

  /// 봉천임장왕(9)이 만든 크루. 와이어프레임 D4 의 칩 건수와 같게 상태를 섞었다.
  private lazy var mySchedules: [CrewSchedule] = {
    let mine = SampleCrewFixture.publicSchedules.filter { $0.crewLeaderUserId == 9 }
    let draft = Self.draftSchedule(
      id: 9101,
      draft: CrewScheduleDraft(
        title: "신림 재개발 구역 임장",
        startAt: SampleCrewFixture.day(21, hour: 10),
        endAt: SampleCrewFixture.day(21, hour: 13),
        maxParticipants: 6,
        cost: 20_000,
        description: "신림동 재개발 구역의 사업 단계와 골목 상권을 같이 봐요.",
        province: "서울특별시",
        city: "관악구",
        district: "신림동",
        recruitEndAt: SampleCrewFixture.deadline(14),
        analysisTopics: [.commercial, .price],
        targetNote: "신림역 주변 골목 상권",
        meetingPlace: "신림역 3번 출구 앞",
        operationNotice: "편한 신발",
        propertyIds: [7006, 7008]
      )
    )
    let completed = SampleCrewFixture.schedule(
      id: 9102, title: "상도 래미안 시세 비교", status: .completed, city: "동작구", district: "상도동",
      meetingInDays: -12, capacity: 6, current: 4, cost: 10_000, deadlineInDays: -16, propertyCount: 2,
      leader: SampleCrewFixture.bongcheonKing
    )
    let cancelled = SampleCrewFixture.schedule(
      id: 9103, title: "흑석 뉴타운 재개발 임장", status: .cancelled, city: "동작구", district: "흑석동",
      meetingInDays: -3, capacity: 10, current: 2, cost: 25_000, deadlineInDays: -6, propertyCount: 3,
      leader: SampleCrewFixture.bongcheonKing
    )
    return [draft] + mine + [completed, cancelled]
  }()

  private var nextID = 9200

  /// 제목에 '겹침'이 들어가면 같은 날 시간이 겹친다고 응답한다 (409 안내 확인용).
  private func checkConflict(_ draft: CrewScheduleDraft, excluding id: Int?) throws {
    guard draft.title.contains("겹침") else { return }
    throw CrewServerError(code: .unknown, statusCode: 409, message: nil, inProgress: nil)
  }

  private static func draftSchedule(id: Int, draft: CrewScheduleDraft, status: CrewScheduleStatusType? = .draft) -> CrewSchedule {
    let properties = draft.propertyIds.enumerated().compactMap { index, propertyID in
      SampleCrewCreateFixture.property(id: propertyID).map { SampleCrewCreateFixture.crewProperty($0, order: index + 1) }
    }
    return CrewSchedule(
      id: id,
      crewLeaderUserId: SampleCrewFixture.bongcheonKing.crewLeaderUserId,
      title: draft.title,
      description: draft.description,
      status: status,
      province: draft.province,
      city: draft.city,
      district: draft.district,
      meetingStartAt: draft.startAt,
      meetingEndAt: draft.endAt,
      maxParticipants: draft.maxParticipants,
      currentParticipants: 0,
      requiredParticipants: (draft.maxParticipants + 1) / 2,
      cost: draft.cost,
      recruitStartAt: draft.recruitStartAt,
      recruitEndAt: draft.recruitEndAt,
      analysisTopics: draft.analysisTopics,
      targetNote: draft.targetNote,
      propertyIds: draft.propertyIds,
      propertyCount: draft.propertyIds.count,
      properties: properties,
      leader: SampleCrewFixture.bongcheonKing,
      leaderIntro: draft.leaderIntro,
      introTemplateId: draft.introTemplateId,
      meetingPlace: draft.meetingPlace,
      meetingPlaceAddress: draft.meetingPlaceAddress,
      meetingPlaceLatitude: draft.meetingPlaceLatitude,
      meetingPlaceLongitude: draft.meetingPlaceLongitude,
      operationNotice: draft.operationNotice
    )
  }

  private static func copy(_ schedule: CrewSchedule, status: CrewScheduleStatusType) -> CrewSchedule {
    CrewSchedule(
      id: schedule.id,
      crewLeaderUserId: schedule.crewLeaderUserId,
      title: schedule.title,
      description: schedule.description,
      status: status,
      province: schedule.province,
      city: schedule.city,
      district: schedule.district,
      meetingStartAt: schedule.meetingStartAt,
      meetingEndAt: schedule.meetingEndAt,
      maxParticipants: schedule.maxParticipants,
      currentParticipants: schedule.currentParticipants,
      requiredParticipants: schedule.requiredParticipants,
      cost: schedule.cost,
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
      meetingPlace: schedule.meetingPlace,
      meetingPlaceAddress: schedule.meetingPlaceAddress,
      meetingPlaceLatitude: schedule.meetingPlaceLatitude,
      meetingPlaceLongitude: schedule.meetingPlaceLongitude,
      operationNotice: schedule.operationNotice,
      publishedAt: Date()
    )
  }

  private func tab(of status: CrewScheduleStatusType?) -> CrewLeaderScheduleTabType? {
    switch status {
    case .draft: .draft
    case .recruiting, .upcoming: .recruiting
    case .closed, .completed: .done
    case .cancelled, .failed: .cancelled
    case .deleted, .none: nil
    }
  }

  /// 서버 규칙과 같게: 제목 '{1번 물건 동} {용도} {n}곳 같이 임장해요', 지역은 1번 물건 주소,
  /// 임장일은 가장 빠른 매각기일 전 마지막 일요일, 모집 마감은 그 3일 전 24:00
  func prefill(propertyIds: [Int]) async throws -> CrewSchedulePrefill {
    let properties = propertyIds.compactMap(SampleCrewCreateFixture.property(id:))
    let available = properties.filter { !$0.isSoldOut }
    guard let first = available.first else {
      return CrewSchedulePrefill(
        propertyIds: [], excludedPropertyIds: propertyIds, title: nil, province: nil, city: nil, district: nil,
        earliestSalesDate: nil, scheduleDate: nil, recruitEndAt: nil, description: nil
      )
    }
    let parts = first.address.split(separator: " ").map(String.init)
    let calendar = Calendar(identifier: .gregorian)
    let earliest = available.map { SampleCrewFixture.day($0.saleInDays) }.min() ?? SampleCrewFixture.day(first.saleInDays)
    var scheduleDate = calendar.date(byAdding: .day, value: -1, to: earliest) ?? earliest
    while calendar.component(.weekday, from: scheduleDate) != 1 {
      scheduleDate = calendar.date(byAdding: .day, value: -1, to: scheduleDate) ?? scheduleDate
    }
    // 모집 마감(임장일 3일 전 24:00 = 2일 전 0시)이 오늘부터 3일이 안 되면 제안하지 않는다.
    let recruitEndAt = calendar.date(byAdding: .day, value: -2, to: scheduleDate) ?? scheduleDate
    let isPeriodEnough = recruitEndAt.timeIntervalSinceNow >= 3 * 86_400
    let usage = first.category == .apartment ? "아파트" : "빌라"
    return CrewSchedulePrefill(
      propertyIds: available.map(\.id),
      excludedPropertyIds: properties.filter(\.isSoldOut).map(\.id),
      title: "\(parts.count > 2 ? parts[2] : "") \(usage) \(available.count)곳 같이 임장해요",
      province: parts.first,
      city: parts.count > 1 ? parts[1] : nil,
      district: parts.count > 2 ? parts[2] : nil,
      earliestSalesDate: earliest,
      scheduleDate: isPeriodEnough ? scheduleDate : nil,
      recruitEndAt: isPeriodEnough ? recruitEndAt : nil,
      description: SampleCrewCreateFixture.summary(available)
    )
  }

  func createSchedule(_ draft: CrewScheduleDraft) async throws -> CrewSchedule {
    try checkConflict(draft, excluding: nil)
    nextID += 1
    let schedule = Self.draftSchedule(id: nextID, draft: draft)
    mySchedules.insert(schedule, at: 0)
    return schedule
  }

  func updateSchedule(scheduleId: Int, draft: CrewScheduleDraft, scope: CrewScheduleEditScopeType) async throws -> CrewSchedule {
    try checkConflict(draft, excluding: scheduleId)
    // 게시한 크루의 모집 글 수정 (E6-6): 크루원 수와 상태는 그대로 두고 고친 항목만 바꾼다.
    let mine = mySchedules.firstIndex(where: { $0.id == scheduleId })
    if let updated = try SampleCrewManageStore.shared.update(
      scheduleID: scheduleId, draft: draft, scope: scope, base: mine.map { mySchedules[$0] }
    ) {
      if let mine { mySchedules[mine] = updated }
      return updated
    }
    guard let index = mySchedules.firstIndex(where: { $0.id == scheduleId }) else { throw URLError(.fileDoesNotExist) }
    let schedule = Self.draftSchedule(id: scheduleId, draft: draft, status: mySchedules[index].status)
    mySchedules[index] = schedule
    return schedule
  }

  func setProperties(scheduleId: Int, propertyIds: [Int]) async throws -> CrewSchedule {
    guard let schedule = mySchedules.first(where: { $0.id == scheduleId }) else { throw URLError(.fileDoesNotExist) }
    return schedule
  }

  /// 모집 시작 예약이 뒤면 모집예정, 아니면 모집 중
  func publish(scheduleId: Int) async throws -> CrewSchedule {
    guard let index = mySchedules.firstIndex(where: { $0.id == scheduleId }) else { throw URLError(.fileDoesNotExist) }
    let current = mySchedules[index]
    let status: CrewScheduleStatusType = (current.recruitStartAt ?? .distantPast) > Date() ? .upcoming : .recruiting
    let published = Self.copy(current, status: status)
    mySchedules[index] = published
    return published
  }

  func deleteSchedule(scheduleId: Int) async throws {
    mySchedules.removeAll { $0.id == scheduleId }
  }

  /// 이어서 작성 (SampleCrewScheduleUsecase.fetchSchedule 이 찾는다)
  func schedule(id: Int) -> CrewSchedule? {
    mySchedules.first { $0.id == id }
  }

  func cancelSchedule(scheduleId: Int, reason: String?) async throws {
    let mine = mySchedules.firstIndex(where: { $0.id == scheduleId })
    let cancelled = try SampleCrewManageStore.shared.cancel(scheduleID: scheduleId, base: mine.map { mySchedules[$0] })
    // 크루장 센터 '취소' 칩과 건수에도 바로 보이게 한다 (모집 관리 샘플 크루는 목록 맨 앞에 넣는다).
    if let mine {
      mySchedules[mine] = cancelled
    } else {
      mySchedules.insert(cancelled, at: 0)
    }
  }

  func completeSchedule(scheduleId: Int) async throws {
    let mine = mySchedules.firstIndex(where: { $0.id == scheduleId })
    let completed = try SampleCrewManageStore.shared.complete(scheduleID: scheduleId, base: mine.map { mySchedules[$0] })
    if let mine { mySchedules[mine] = completed }
  }

  func fetchMySchedules(tab: CrewLeaderScheduleTabType?, cursor: Int?) async throws -> CrewCursorPage<CrewSchedule> {
    let items = mySchedules.filter { tab == nil || self.tab(of: $0.status) == tab }
    return CrewCursorPage(items: items, hasNext: false, cursor: nil, totalCount: items.count)
  }

  func fetchSummary() async throws -> CrewLeaderScheduleSummary {
    var tabCounts: [CrewLeaderScheduleTabType: Int] = [:]
    var statusCounts: [CrewScheduleStatusType: Int] = [:]
    for schedule in mySchedules {
      if let tab = tab(of: schedule.status) { tabCounts[tab, default: 0] += 1 }
      if let status = schedule.status { statusCounts[status, default: 0] += 1 }
    }
    let operating = mySchedules.filter { $0.status == .recruiting || $0.status == .closed }
    return CrewLeaderScheduleSummary(
      tabCounts: tabCounts,
      statusCounts: statusCounts,
      operatingCount: operating.count,
      closingSoon: operating
        .filter { $0.status == .recruiting }
        .min { ($0.recruitEndAt ?? .distantFuture) < ($1.recruitEndAt ?? .distantFuture) }
    )
  }

  func fetchCrewMembers(scheduleId: Int, filter: CrewLeaderMatchFilterType?) async throws -> CrewLeaderScheduleMatches {
    try await Task.sleep(for: .milliseconds(200))
    return SampleCrewManageStore.shared.members(
      scheduleID: scheduleId,
      filter: filter,
      base: mySchedules.first { $0.id == scheduleId }
    )
  }
}

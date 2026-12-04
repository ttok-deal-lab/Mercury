//
//  SampleCrewScheduleUsecase.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

import Domain

/// 서버 없이 목록 · 크루 만들기 흐름을 확인하기 위한 메모리 저장소. 만든 크루는 DRAFT 로 내 크루에 쌓인다.
final class SampleCrewScheduleUsecase: CrewScheduleUsecasable, @unchecked Sendable {
  static let shared = SampleCrewScheduleUsecase()
  
  private var mySchedules: [CrewSchedule] = [
    SampleCrewScheduleUsecase.makeSchedule(id: 11, title: "봉천동 아파트 3곳 같이 임장해요", status: .recruiting, current: 5, max: 10, recruitDays: 3),
    SampleCrewScheduleUsecase.makeSchedule(id: 12, title: "봉천동 빌라 경매 기초 임장", status: .recruiting, current: 3, max: 8, recruitDays: 9),
    SampleCrewScheduleUsecase.makeSchedule(id: 13, title: "신림 재개발 구역 임장", status: .draft, current: 0, max: 6, recruitDays: 0),
    SampleCrewScheduleUsecase.makeSchedule(id: 14, title: "사당역 오피스텔 투어", status: .closed, current: 6, max: 6, recruitDays: 0),
    SampleCrewScheduleUsecase.makeSchedule(id: 15, title: "상도 래미안 시세 비교", status: .completed, current: 4, max: 6, recruitDays: 0),
    SampleCrewScheduleUsecase.makeSchedule(id: 16, title: "흑석 뉴타운 재개발 임장", status: .cancelled, current: 2, max: 10, recruitDays: 0)
  ]
  private let publicSchedules = SampleCrewFixture.publicSchedules
  private var openAlarmedIDs = Set<Int>()
  /// 목록이 짧아도 다음 페이지 로드를 확인할 수 있게 작게 잡는다.
  private let pageSize = 5
  
  func createSchedule(_ request: CrewScheduleCreateRequest) async throws -> CrewSchedule {
    try await Task.sleep(for: .milliseconds(300))
    let schedule = CrewSchedule(
      id: 100 + mySchedules.count,
      crewLeaderUserId: 0,
      title: request.title,
      description: request.description,
      status: .draft,
      province: request.province,
      city: request.city,
      district: request.district,
      meetingStartAt: request.startAt,
      meetingEndAt: request.endAt,
      maxParticipants: request.maxParticipants,
      currentParticipants: 0,
      requiredParticipants: (request.maxParticipants + 1) / 2,
      cost: request.cost,
      recruitEndAt: request.recruitEndAt,
      propertyIds: request.propertyIds,
      meetingPlace: request.meetingPlace,
      operationNotice: request.operationNotice
    )
    mySchedules.insert(schedule, at: 0)
    return schedule
  }
  
  func updateProperties(scheduleId: Int, propertyIds: [Int]) async throws -> CrewSchedule {
    try await fetchSchedule(id: scheduleId)
  }
  
  func publish(scheduleId: Int) async throws -> CrewSchedule {
    try await fetchSchedule(id: scheduleId)
  }
  
  func searchSchedules(condition: CrewScheduleSearchCondition, cursor: Int?) async throws -> CrewCursorPage<CrewSchedule> {
    let matched = sorted(filtered(condition), by: condition.order ?? (condition.keyword == nil ? .recruitEndAsc : .relevance))
    let offset = cursor ?? 0
    let page = Array(matched.dropFirst(offset).prefix(pageSize))
    let nextOffset = offset + page.count
    return CrewCursorPage(
      items: page,
      hasNext: nextOffset < matched.count,
      cursor: nextOffset < matched.count ? nextOffset : nil,
      totalCount: cursor == nil ? matched.count : nil
    )
  }
  
  func fetchMySchedules(cursor: Int?) async throws -> CrewCursorPage<CrewSchedule> {
    CrewCursorPage(items: mySchedules, hasNext: false, cursor: nil)
  }
  
  func fetchMyMatches(cursor: Int?) async throws -> CrewCursorPage<CrewMatch> {
    let match = CrewMatch(id: 1, crewScheduleId: 102, crewLeaderUserId: 9, participantCount: 1, status: .confirmed)
    return CrewCursorPage(items: [match], hasNext: false, cursor: nil)
  }
  
  func fetchJoinedSchedules(cursor: Int?) async throws -> CrewCursorPage<CrewSchedule> {
    CrewCursorPage(items: publicSchedules.filter { $0.id == 102 }, hasNext: false, cursor: nil)
  }
  
  func fetchSchedule(id: Int) async throws -> CrewSchedule {
    // 모집 관리(E6) 샘플 크루와 크루장이 모집 관리에서 고치거나 취소, 완료한 크루
    if let schedule = SampleCrewManageStore.shared.schedule(id: id) {
      return schedule
    }
    // 임장이 끝난 크루(크루장 프로필 B2-1, 리뷰 C9)는 따로 둔 샘플에서 찾는다.
    if let schedule = SampleCrewCompletedFixture.schedule(id: id) {
      return schedule
    }
    if let schedule = SampleCrewMemberFixture.schedule(id: id)
      ?? SampleCrewJoinFixture.schedule(id: id)
      ?? SampleCrewDetailFixture.schedule(id: id) {
      return applyingOpenAlarm(schedule)
    }
    if let schedule = mySchedules.first(where: { $0.id == id }) {
      return schedule
    }
    // 크루장이 만든 크루 (작성 중 이어서 작성, 방금 만든 크루)
    guard let schedule = SampleCrewOperationUsecase.shared.schedule(id: id) else {
      throw URLError(.fileDoesNotExist)
    }
    return schedule
  }
  
  /// 오픈 알림을 신청해 둔 크루는 보는 사람 상태에 반영해 돌려준다.
  private func applyingOpenAlarm(_ schedule: CrewSchedule) -> CrewSchedule {
    guard openAlarmedIDs.contains(schedule.id), let viewer = schedule.viewer else { return schedule }
    return SampleCrewDetailFixture.detail(
      schedule,
      description: schedule.description,
      analysisTopics: schedule.analysisTopics,
      properties: schedule.properties,
      leaderIntro: schedule.leaderIntro,
      viewer: SampleCrewDetailFixture.viewer(role: viewer.role, match: viewer.match, isOpenAlarmed: true)
    )
  }
  
  func countSchedules(condition: CrewScheduleSearchCondition) async throws -> Int {
    filtered(condition).count
  }
  
  /// 지역은 동 이름, 크루는 제목, 크루장은 이름에 검색어가 들어간 것을 묶음마다 5개까지 돌려준다.
  func fetchSuggestions(keyword: String) async throws -> CrewSearchSuggestions {
    var seenRegions = Set<String>()
    let regions = publicSchedules
      .filter { $0.district.contains(keyword) || $0.city.contains(keyword) }
      .filter { seenRegions.insert($0.city + $0.district).inserted }
      .map { schedule in
        CrewSearchSuggestion(
          type: .region,
          label: [schedule.province, schedule.city, schedule.district].joined(separator: " "),
          region: CrewScheduleRegion(province: schedule.province, city: schedule.city, district: schedule.district),
          scheduleId: nil,
          crewLeaderUserId: nil
        )
      }
    let schedules = publicSchedules
      .filter { $0.title.contains(keyword) }
      .map { CrewSearchSuggestion(type: .schedule, label: $0.title, region: nil, scheduleId: $0.id, crewLeaderUserId: nil) }
    var seenLeaders = Set<Int>()
    let leaders = publicSchedules
      .compactMap(\.leader)
      .filter { $0.leaderName.contains(keyword) && seenLeaders.insert($0.crewLeaderUserId).inserted }
      .map { CrewSearchSuggestion(type: .leader, label: $0.leaderName, region: nil, scheduleId: nil, crewLeaderUserId: $0.crewLeaderUserId) }
    return CrewSearchSuggestions(
      regions: Array(regions.prefix(5)),
      schedules: Array(schedules.prefix(5)),
      leaders: Array(leaders.prefix(5))
    )
  }
  
  func fetchSchedules(salesId: Int) async throws -> [CrewSchedule] {
    SamplePropertyCrewFixture.schedules(salesID: salesId)
  }
  
  func setOpenAlarm(scheduleId: Int, isOn: Bool) async throws -> Bool {
    if isOn {
      openAlarmedIDs.insert(scheduleId)
    } else {
      openAlarmedIDs.remove(scheduleId)
    }
    return isOn
  }
  
  /// 서버 검색 규칙을 흉내 낸다: 기본은 모집 중만, 모집예정은 켰을 때만, 검색어가 있으면 성사 크루도 포함
  private func filtered(_ condition: CrewScheduleSearchCondition) -> [CrewSchedule] {
    publicSchedules.filter { schedule in
      switch schedule.status {
      case .recruiting: break
      case .upcoming: guard condition.includeUpcoming else { return false }
      case .closed: guard condition.keyword != nil else { return false }
      default: return false
      }
      if !condition.regions.isEmpty {
        let isInRegion = condition.regions.contains { region in
          region.province == schedule.province
            && (region.city == nil || region.city == schedule.city)
            && (region.district == nil || region.district == schedule.district)
        }
        guard isInRegion else { return false }
      }
      if let minPrice = condition.minPrice, schedule.cost < minPrice { return false }
      if let maxPrice = condition.maxPrice, schedule.cost > maxPrice { return false }
      if let fromDate = condition.fromDate, let meetingStartAt = schedule.meetingStartAt, meetingStartAt < fromDate { return false }
      if let toDate = condition.toDate, let meetingStartAt = schedule.meetingStartAt,
         meetingStartAt >= toDate.addingTimeInterval(24 * 60 * 60) { return false }
      if let keyword = condition.keyword, !keyword.isEmpty {
        let haystack = [schedule.title, schedule.city, schedule.district, schedule.leader?.leaderName ?? ""].joined(separator: " ")
        guard haystack.contains(keyword) else { return false }
      }
      return true
    }
  }
  
  private func sorted(_ schedules: [CrewSchedule], by order: CrewScheduleOrderType) -> [CrewSchedule] {
    switch order {
    case .recruitEndAsc:
      return schedules.sorted { ($0.recruitEndAt ?? .distantFuture) < ($1.recruitEndAt ?? .distantFuture) }
    case .relevance:
      // 서버의 정확도 계산은 흉내 낼 수 없어 와이어프레임(A9)처럼 모집이 끝난 크루를 뒤에 둔다.
      return schedules.sorted {
        let isClosed = ($0.status == .closed, $1.status == .closed)
        if isClosed.0 != isClosed.1 { return !isClosed.0 }
        return ($0.recruitEndAt ?? .distantFuture) < ($1.recruitEndAt ?? .distantFuture)
      }
    case .recruitEndDesc:
      return schedules.sorted { ($0.recruitEndAt ?? .distantPast) > ($1.recruitEndAt ?? .distantPast) }
    case .priceAsc:
      return schedules.sorted { $0.cost < $1.cost }
    case .priceDesc:
      return schedules.sorted { $0.cost > $1.cost }
    case .remainingDesc:
      return schedules.sorted { $0.remainingSeats > $1.remainingSeats }
    case .remainingAsc:
      return schedules.sorted { $0.remainingSeats < $1.remainingSeats }
    }
  }
  
  private static func makeSchedule(
    id: Int,
    title: String,
    status: CrewScheduleStatusType,
    current: Int,
    max: Int,
    recruitDays: Int
  ) -> CrewSchedule {
    CrewSchedule(
      id: id,
      crewLeaderUserId: 9,
      title: title,
      description: nil,
      status: status,
      province: "서울특별시",
      city: "관악구",
      district: "봉천동",
      meetingStartAt: nil,
      meetingEndAt: nil,
      maxParticipants: max,
      currentParticipants: current,
      requiredParticipants: (max + 1) / 2,
      cost: 10000,
      recruitEndAt: Calendar.current.date(byAdding: .day, value: recruitDays, to: Date()),
      propertyIds: [],
      meetingPlace: nil,
      operationNotice: nil
    )
  }
}

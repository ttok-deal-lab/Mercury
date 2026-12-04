//
//  CrewScheduleUsecase.swift
//  Domain
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

import AppFoundation

public final class CrewScheduleUsecase: CrewScheduleUsecasable {
  
  /// 스펙 기본값과 같은 페이지 크기
  private let pageSize = 10
  /// 자동완성 그룹(지역, 크루, 크루장)마다 받는 개수
  private let suggestionSize = 5
  private let maxJoinedPageFetch = 5
  private let repository: CrewScheduleRepositoriable
  
  public init(repository: CrewScheduleRepositoriable) {
    self.repository = repository
  }
  
  public func createSchedule(_ request: CrewScheduleCreateRequest) async throws -> CrewSchedule {
    guard request.endAt > request.startAt, request.propertyIds.count <= 10 else {
      throw MercuryError(.crewInvalidRequest)
    }
    return try await repository.createSchedule(request)
  }
  
  public func updateProperties(scheduleId: Int, propertyIds: [Int]) async throws -> CrewSchedule {
    guard (1...10).contains(propertyIds.count), Set(propertyIds).count == propertyIds.count else {
      throw MercuryError(.crewInvalidRequest)
    }
    return try await repository.updateProperties(scheduleId: scheduleId, propertyIds: propertyIds)
  }
  
  public func publish(scheduleId: Int) async throws -> CrewSchedule {
    try await repository.publish(scheduleId: scheduleId)
  }
  
  public func searchSchedules(condition: CrewScheduleSearchCondition, cursor: Int?) async throws -> CrewCursorPage<CrewSchedule> {
    try await repository.searchSchedules(condition: condition, cursor: cursor, size: pageSize)
  }
  
  public func fetchMySchedules(cursor: Int?) async throws -> CrewCursorPage<CrewSchedule> {
    try await repository.fetchMySchedules(cursor: cursor, size: pageSize)
  }
  
  public func fetchMyMatches(cursor: Int?) async throws -> CrewCursorPage<CrewMatch> {
    try await repository.fetchMyMatches(cursor: cursor, size: pageSize)
  }
  
  public func fetchJoinedSchedules(cursor: Int?) async throws -> CrewCursorPage<CrewSchedule> {
    var cursor = cursor
    var schedules: [CrewSchedule] = []
    var hasNext = false
    var fetchedPageCount = 0
    // 한 페이지가 모두 취소된 참가면 결과가 비어 목록 끝 감지(다음 페이지 로드) 가 일어나지 않으므로,
    // 보여줄 크루가 나올 때까지 다음 참가 페이지를 이어서 받는다.
    repeat {
      let matchPage = try await repository.fetchMyMatches(cursor: cursor, size: pageSize)
      let scheduleIds = matchPage.items
        .filter { $0.status?.isParticipating ?? false }
        .map(\.crewScheduleId)
      // 참가 응답에는 크루 정보가 없어 상세를 따로 받는다. 페이지 크기가 작아 순서대로 호출한다.
      for id in scheduleIds {
        do {
          schedules.append(try await repository.fetchSchedule(id: id))
        } catch {
          // 삭제 · 비공개된 크루 하나 때문에 내 크루 전체가 실패하지 않도록 건너뛴다.
          Log.debug("참가한 크루 상세 조회 실패 id=\(id): \(error)")
        }
      }
      hasNext = matchPage.hasNext
      cursor = matchPage.cursor
      fetchedPageCount += 1
      // 서버가 같은 커서를 계속 주는 경우에도 끝나도록 한 번에 받는 페이지 수를 제한한다.
    } while schedules.isEmpty && hasNext && cursor != nil && fetchedPageCount < maxJoinedPageFetch
    return CrewCursorPage(items: schedules, hasNext: hasNext, cursor: cursor)
  }
  
  public func fetchSchedule(id: Int) async throws -> CrewSchedule {
    try await repository.fetchSchedule(id: id)
  }
  
  public func countSchedules(condition: CrewScheduleSearchCondition) async throws -> Int {
    try await repository.countSchedules(condition: condition)
  }
  
  public func fetchSuggestions(keyword: String) async throws -> CrewSearchSuggestions {
    let keyword = keyword.trimmingCharacters(in: .whitespacesAndNewlines)
    guard !keyword.isEmpty else {
      return CrewSearchSuggestions(regions: [], schedules: [], leaders: [])
    }
    return try await repository.fetchSuggestions(keyword: keyword, size: suggestionSize)
  }
  
  public func fetchSchedules(salesId: Int) async throws -> [CrewSchedule] {
    try await repository.fetchSchedules(salesId: salesId)
  }
  
  public func setOpenAlarm(scheduleId: Int, isOn: Bool) async throws -> Bool {
    try await repository.setOpenAlarm(scheduleId: scheduleId, isOn: isOn)
  }
}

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
  private let repository: CrewScheduleRepositoriable
  
  public init(repository: CrewScheduleRepositoriable) {
    self.repository = repository
  }
  
  public func searchSchedules(condition: CrewScheduleSearchCondition, cursor: Int?) async throws -> CrewCursorPage<CrewSchedule> {
    try await repository.searchSchedules(condition: condition, cursor: cursor, size: pageSize)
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

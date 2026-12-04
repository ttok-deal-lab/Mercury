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
  private let publicSchedules: [CrewSchedule] = [
    SampleCrewScheduleUsecase.makeSchedule(id: 1, title: "관악구 봉천동 일대", status: .recruiting, current: 3, max: 10, recruitDays: 7),
    SampleCrewScheduleUsecase.makeSchedule(id: 2, title: "강남구 역삼동 아파트", status: .closed, current: 6, max: 8, recruitDays: 0),
    SampleCrewScheduleUsecase.makeSchedule(id: 3, title: "마포구 상암동 오피스텔", status: .completed, current: 4, max: 4, recruitDays: 0)
  ]
  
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
    CrewCursorPage(items: publicSchedules, hasNext: false, cursor: nil)
  }
  
  func fetchMySchedules(cursor: Int?) async throws -> CrewCursorPage<CrewSchedule> {
    CrewCursorPage(items: mySchedules, hasNext: false, cursor: nil)
  }
  
  func fetchMyMatches(cursor: Int?) async throws -> CrewCursorPage<CrewMatch> {
    let match = CrewMatch(id: 1, crewScheduleId: 1, crewLeaderUserId: 9, participantCount: 1, status: .confirmed)
    return CrewCursorPage(items: [match], hasNext: false, cursor: nil)
  }
  
  func fetchJoinedSchedules(cursor: Int?) async throws -> CrewCursorPage<CrewSchedule> {
    CrewCursorPage(items: publicSchedules.filter { $0.id == 1 }, hasNext: false, cursor: nil)
  }
  
  func fetchSchedule(id: Int) async throws -> CrewSchedule {
    guard let schedule = (mySchedules + publicSchedules).first(where: { $0.id == id }) else {
      throw URLError(.fileDoesNotExist)
    }
    return schedule
  }
  
  func countSchedules(condition: CrewScheduleSearchCondition) async throws -> Int {
    publicSchedules.count
  }
  
  func fetchSuggestions(keyword: String) async throws -> CrewSearchSuggestions {
    CrewSearchSuggestions(regions: [], schedules: [], leaders: [])
  }
  
  func fetchSchedules(salesId: Int) async throws -> [CrewSchedule] {
    []
  }
  
  func setOpenAlarm(scheduleId: Int, isOn: Bool) async throws -> Bool {
    isOn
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

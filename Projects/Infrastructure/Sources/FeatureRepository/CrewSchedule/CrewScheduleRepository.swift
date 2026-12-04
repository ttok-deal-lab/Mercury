//
//  CrewScheduleRepository.swift
//  Infrastructure
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

public final class CrewScheduleRepository: CrewScheduleRepositoriable {
  private let signInInformation = MercuryContainer.shared.resolve(SignInInformationReadable.self)
  
  public init() { }
  
  public func createSchedule(_ request: CrewScheduleCreateRequest) async throws -> CrewSchedule {
    var body: [String: Any] = [
      "title": request.title,
      "scheduleDate": CrewDateFormat.date.string(from: request.startAt),
      "startTime": CrewDateFormat.time.string(from: request.startAt),
      "endTime": CrewDateFormat.time.string(from: request.endAt),
      "maxParticipants": request.maxParticipants,
      "cost": request.cost,
      "province": request.province,
      "city": request.city,
      "district": request.district,
      "propertyIds": request.propertyIds
    ]
    body["description"] = request.description
    body["recruitEndAt"] = request.recruitEndAt.map { CrewDateFormat.dateTimeMinute.string(from: $0) }
    body["meetingPlace"] = request.meetingPlace
    body["operationNotice"] = request.operationNotice
    
    let userID = try currentUserID()
    return try await requestSchedule(.create(userID: userID, body: body), conflict: .crewScheduleTimeConflict)
  }
  
  public func updateProperties(scheduleId: Int, propertyIds: [Int]) async throws -> CrewSchedule {
    let userID = try currentUserID()
    return try await requestSchedule(
      .updateProperties(userID: userID, scheduleID: scheduleId, propertyIds: propertyIds),
      conflict: .crewInvalidRequest
    )
  }
  
  public func publish(scheduleId: Int) async throws -> CrewSchedule {
    let userID = try currentUserID()
    return try await requestSchedule(.publish(userID: userID, scheduleID: scheduleId), conflict: .crewInvalidRequest)
  }
  
  public func searchSchedules(condition: CrewScheduleSearchCondition, cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewSchedule> {
    var query = filterQuery(condition)
    query["order"] = condition.order?.rawValue
    do {
      return try await CrewScheduleAPI.search(userID: viewerUserID, query: query, cursor: cursor, size: size)
        .request(CrewCursorPageDTO<CrewScheduleDTO>.self)
        .toPage { $0.toCrewSchedule() }
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }
  
  public func countSchedules(condition: CrewScheduleSearchCondition) async throws -> Int {
    do {
      return try await CrewScheduleAPI.count(userID: viewerUserID, query: filterQuery(condition))
        .request(CrewScheduleCountDTO.self)
        .count ?? 0
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }
  
  public func fetchSuggestions(keyword: String, size: Int) async throws -> CrewSearchSuggestions {
    do {
      return try await CrewScheduleAPI.suggestions(userID: viewerUserID, keyword: keyword, size: size)
        .request(CrewSearchSuggestionsDTO.self)
        .toCrewSearchSuggestions()
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }
  
  public func fetchSchedules(salesId: Int) async throws -> [CrewSchedule] {
    do {
      return try await CrewScheduleAPI.bySales(userID: viewerUserID, salesID: salesId)
        .request([CrewScheduleDTO].self)
        .compactMap { $0.toCrewSchedule() }
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }
  
  public func setOpenAlarm(scheduleId: Int, isOn: Bool) async throws -> Bool {
    let userID = try currentUserID()
    do {
      return try await CrewScheduleAPI.openAlarm(userID: userID, scheduleID: scheduleId, isOn: isOn)
        .request(CrewScheduleOpenAlarmDTO.self)
        .openAlarmed ?? isOn
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }
  
  public func fetchMySchedules(cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewSchedule> {
    let userID = try currentUserID()
    return try await CrewScheduleAPI.mySchedules(userID: userID, cursor: cursor, size: size)
      .request(CrewCursorPageDTO<CrewScheduleDTO>.self)
      .toPage { $0.toCrewSchedule() }
  }
  
  public func fetchMyMatches(cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewMatch> {
    let userID = try currentUserID()
    return try await CrewScheduleAPI.myMatches(userID: userID, cursor: cursor, size: size)
      .request(CrewCursorPageDTO<CrewMatchDTO>.self)
      .toPage { $0.toCrewMatch() }
  }
  
  public func fetchSchedule(id: Int) async throws -> CrewSchedule {
    let userID = try currentUserID()
    do {
      guard let schedule = try await CrewScheduleAPI.detail(userID: userID, scheduleID: id)
        .request(CrewScheduleDTO.self)
        .toCrewSchedule() else {
        throw MercuryError(.failToDeserializedDataToJSON)
      }
      return schedule
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }
  
  // MARK: - private method
  
  /// 로그인 전에도 목록은 볼 수 있어 없으면 헤더를 뺀다.
  private var viewerUserID: Int? {
    signInInformation.userInfo?.id
  }
  
  /// 검색과 건수 조회가 함께 쓰는 필터 조건
  private func filterQuery(_ condition: CrewScheduleSearchCondition) -> [String: Any] {
    var query: [String: Any] = [:]
    if !condition.regions.isEmpty {
      // 서버 형식: {시/도} 또는 {시/도}/{시/군/구} 또는 {시/도}/{시/군/구}/{동}
      query["region"] = condition.regions.map { region in
        [region.province, region.city, region.district].compactMap { $0 }.joined(separator: "/")
      }
    }
    query["fromDate"] = condition.fromDate.map { CrewDateFormat.date.string(from: $0) }
    query["toDate"] = condition.toDate.map { CrewDateFormat.date.string(from: $0) }
    query["minPrice"] = condition.minPrice
    query["maxPrice"] = condition.maxPrice
    query["keyword"] = condition.keyword?.nilIfEmpty
    if condition.includeUpcoming {
      query["includeUpcoming"] = true
    }
    return query
  }
  
  private func currentUserID() throws -> Int {
    guard let userID = signInInformation.userInfo?.id else {
      throw MercuryError(.notFoundUser)
    }
    return userID
  }
  
  private func requestSchedule(_ api: CrewScheduleAPI, conflict: MercuryErrorDefine) async throws -> CrewSchedule {
    do {
      guard let schedule = try await api.request(CrewScheduleDTO.self).toCrewSchedule() else {
        throw MercuryError(.failToDeserializedDataToJSON)
      }
      return schedule
    } catch {
      throw CrewHTTPErrorMapper.map(error, conflict: conflict)
    }
  }
}

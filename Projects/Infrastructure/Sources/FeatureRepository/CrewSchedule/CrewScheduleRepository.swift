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
    var query: [String: Any] = ["order": condition.order.rawValue]
    query["province"] = condition.province
    query["city"] = condition.city
    query["district"] = condition.district
    query["fromDate"] = condition.fromDate.map { CrewDateFormat.date.string(from: $0) }
    query["toDate"] = condition.toDate.map { CrewDateFormat.date.string(from: $0) }
    query["minPrice"] = condition.minPrice
    query["maxPrice"] = condition.maxPrice
    return try await CrewScheduleAPI.search(query: query, cursor: cursor, size: size)
      .request(CrewCursorPageDTO<CrewScheduleDTO>.self)
      .toPage { $0.toCrewSchedule() }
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
    return try await requestSchedule(.detail(userID: userID, scheduleID: id), conflict: .crewInvalidRequest)
  }
  
  // MARK: - private method
  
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

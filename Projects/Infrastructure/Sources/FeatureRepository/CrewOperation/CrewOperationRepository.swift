//
//  CrewOperationRepository.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

public final class CrewOperationRepository: CrewOperationRepositoriable {
  private let signInInformation = MercuryContainer.shared.resolve(SignInInformationReadable.self)

  public init() { }

  public func prefill(propertyIds: [Int]) async throws -> CrewSchedulePrefill {
    let userID = try currentUserID()
    do {
      return try await CrewOperationAPI.prefill(userID: userID, propertyIds: propertyIds)
        .request(CrewSchedulePrefillDTO.self)
        .toCrewSchedulePrefill()
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func createSchedule(_ draft: CrewScheduleDraft) async throws -> CrewSchedule {
    let userID = try currentUserID()
    var body = meetingBody(draft, clearsEmpty: false)
    for (key, value) in contentBody(draft, clearsEmpty: false) {
      body[key] = value
    }
    body["propertyIds"] = draft.propertyIds
    return try await requestSchedule(.create(userID: userID, body: body))
  }

  public func updateSchedule(
    scheduleId: Int,
    draft: CrewScheduleDraft,
    scope: CrewScheduleEditScopeType
  ) async throws -> CrewSchedule {
    let userID = try currentUserID()
    var body = meetingBody(draft, clearsEmpty: true)
    if scope == .all {
      for (key, value) in contentBody(draft, clearsEmpty: true) {
        body[key] = value
      }
    }
    return try await requestSchedule(.update(userID: userID, scheduleID: scheduleId, body: body))
  }

  public func setProperties(scheduleId: Int, propertyIds: [Int]) async throws -> CrewSchedule {
    let userID = try currentUserID()
    return try await requestSchedule(.setProperties(userID: userID, scheduleID: scheduleId, propertyIds: propertyIds))
  }

  public func publish(scheduleId: Int) async throws -> CrewSchedule {
    let userID = try currentUserID()
    return try await requestSchedule(.publish(userID: userID, scheduleID: scheduleId))
  }

  public func deleteSchedule(scheduleId: Int) async throws {
    let userID = try currentUserID()
    try await requestEmpty(.delete(userID: userID, scheduleID: scheduleId))
  }

  public func cancelSchedule(scheduleId: Int, reason: String?) async throws {
    let userID = try currentUserID()
    try await requestEmpty(.cancel(userID: userID, scheduleID: scheduleId, reason: reason))
  }

  public func completeSchedule(scheduleId: Int) async throws {
    let userID = try currentUserID()
    try await requestEmpty(.complete(userID: userID, scheduleID: scheduleId))
  }

  public func fetchMySchedules(
    tab: CrewLeaderScheduleTabType?,
    cursor: Int?,
    size: Int
  ) async throws -> CrewCursorPage<CrewSchedule> {
    let userID = try currentUserID()
    do {
      return try await CrewOperationAPI.mySchedules(userID: userID, tab: tab?.rawValue, cursor: cursor, size: size)
        .request(CrewCursorPageDTO<CrewScheduleDTO>.self)
        .toPage { $0.toCrewSchedule() }
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func fetchSummary() async throws -> CrewLeaderScheduleSummary {
    let userID = try currentUserID()
    do {
      return try await CrewOperationAPI.summary(userID: userID)
        .request(LeaderScheduleSummaryDTO.self)
        .toCrewLeaderScheduleSummary()
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func fetchCrewMembers(scheduleId: Int, filter: CrewLeaderMatchFilterType?) async throws -> CrewLeaderScheduleMatches {
    let userID = try currentUserID()
    do {
      return try await CrewOperationAPI.members(userID: userID, scheduleID: scheduleId, status: filter?.rawValue)
        .request(LeaderScheduleMatchesDTO.self)
        .toCrewLeaderScheduleMatches()
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  // MARK: - private method

  /// 모집 중에도 고칠 수 있는 항목: 임장일, 시간, 모임 장소, 준비사항.
  /// 수정에서는 지운 글을 빈 문자열로 보내야 서버가 지운다 (보내지 않으면 그대로 둔다).
  private func meetingBody(_ draft: CrewScheduleDraft, clearsEmpty: Bool) -> [String: Any] {
    var body: [String: Any] = [
      "scheduleDate": CrewDateFormat.date.string(from: draft.startAt),
      "startTime": CrewDateFormat.time.string(from: draft.startAt),
      "endTime": CrewDateFormat.time.string(from: draft.endAt)
    ]
    body["meetingPlace"] = text(draft.meetingPlace, clearsEmpty: clearsEmpty)
    body["meetingPlaceAddress"] = text(draft.meetingPlaceAddress, clearsEmpty: clearsEmpty)
    // 위도와 경도는 함께 보낸다.
    if let latitude = draft.meetingPlaceLatitude, let longitude = draft.meetingPlaceLongitude {
      body["meetingPlaceLat"] = latitude
      body["meetingPlaceLng"] = longitude
    }
    body["operationNotice"] = text(draft.operationNotice, clearsEmpty: clearsEmpty)
    return body
  }

  /// 작성 중, 모집예정에서만 고칠 수 있는 항목
  private func contentBody(_ draft: CrewScheduleDraft, clearsEmpty: Bool) -> [String: Any] {
    var body: [String: Any] = [
      "title": draft.title,
      "maxParticipants": draft.maxParticipants,
      "cost": draft.cost,
      "province": draft.province,
      "city": draft.city,
      "district": draft.district,
      "analysisTopics": draft.analysisTopics.map(\.rawValue)
    ]
    body["description"] = text(draft.description, clearsEmpty: clearsEmpty)
    if let recruitStartAt = draft.recruitStartAt {
      body["recruitStartAt"] = CrewDateFormat.dateTimeMinute.string(from: recruitStartAt)
    } else if clearsEmpty {
      // 빈 문자열이면 예약을 지워 게시하자마자 모집한다.
      body["recruitStartAt"] = ""
    }
    body["recruitEndAt"] = draft.recruitEndAt.map { CrewDateFormat.dateTimeMinute.string(from: $0) }
    body["targetNote"] = text(draft.targetNote, clearsEmpty: clearsEmpty)
    if let templateID = draft.introTemplateId, draft.leaderIntro?.nilIfEmpty == nil {
      // 템플릿 id 만 보내야 서버가 그 템플릿의 지금 글로 저장한다 (빈 소개를 같이 보내면 지우라는 뜻이 된다).
      body["introTemplateId"] = templateID
    } else {
      body["leaderIntro"] = text(draft.leaderIntro, clearsEmpty: clearsEmpty)
      body["introTemplateId"] = draft.introTemplateId
    }
    return body
  }

  private func text(_ value: String?, clearsEmpty: Bool) -> String? {
    if let value = value?.nilIfEmpty {
      return value
    }
    return clearsEmpty ? "" : nil
  }

  private func requestSchedule(_ api: CrewOperationAPI) async throws -> CrewSchedule {
    do {
      guard let schedule = try await api.request(CrewScheduleDTO.self).toCrewSchedule() else {
        throw MercuryError(.failToDeserializedDataToJSON)
      }
      return schedule
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  private func requestEmpty(_ api: CrewOperationAPI) async throws {
    do {
      try await api.request()
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  private func currentUserID() throws -> Int {
    guard let userID = signInInformation.userInfo?.id else {
      throw MercuryError(.notFoundUser)
    }
    return userID
  }
}

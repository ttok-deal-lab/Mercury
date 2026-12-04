//
//  CrewNoticeRepository.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

public final class CrewNoticeRepository: CrewNoticeRepositoriable {
  private let signInInformation = MercuryContainer.shared.resolve(SignInInformationReadable.self)

  public init() { }

  public func fetchNotices(scheduleId: Int, cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewScheduleNotice> {
    let userID = try currentUserID()
    do {
      return try await CrewNoticeAPI.list(userID: userID, scheduleID: scheduleId, cursor: cursor, size: size)
        .request(CrewCursorPageDTO<CrewScheduleNoticeDTO>.self)
        .toPage { $0.toCrewScheduleNotice() }
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func createNotice(scheduleId: Int, content: String) async throws -> CrewScheduleNotice {
    let userID = try currentUserID()
    return try await requestNotice(.create(userID: userID, scheduleID: scheduleId, content: content))
  }

  public func updateNotice(scheduleId: Int, noticeId: Int, content: String) async throws -> CrewScheduleNotice {
    let userID = try currentUserID()
    return try await requestNotice(.update(userID: userID, scheduleID: scheduleId, noticeID: noticeId, content: content))
  }

  public func deleteNotice(scheduleId: Int, noticeId: Int) async throws {
    let userID = try currentUserID()
    do {
      try await CrewNoticeAPI.delete(userID: userID, scheduleID: scheduleId, noticeID: noticeId).request()
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  // MARK: - private method

  private func requestNotice(_ api: CrewNoticeAPI) async throws -> CrewScheduleNotice {
    do {
      guard let notice = try await api.request(CrewScheduleNoticeDTO.self).toCrewScheduleNotice() else {
        throw MercuryError(.failToDeserializedDataToJSON)
      }
      return notice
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

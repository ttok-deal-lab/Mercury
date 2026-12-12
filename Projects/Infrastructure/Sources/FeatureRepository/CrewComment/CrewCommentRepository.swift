//
//  CrewCommentRepository.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

public final class CrewCommentRepository: CrewCommentRepositoriable {
  private let signInInformation = MercuryContainer.shared.resolve(SignInInformationReadable.self)

  public init() { }

  public func fetchComments(scheduleId: Int, cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewComment> {
    do {
      return try await CrewCommentAPI.list(userID: signInInformation.userInfo?.id, scheduleID: scheduleId, cursor: cursor, size: size)
        .request(CrewCursorPageDTO<CrewScheduleCommentDTO>.self)
        .toPage { $0.toCrewComment() }
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func createComment(scheduleId: Int, content: String, parentCommentId: Int?) async throws -> CrewComment {
    let userID = try currentUserID()
    return try await requestComment(
      .create(userID: userID, scheduleID: scheduleId, content: content, parentCommentID: parentCommentId)
    )
  }

  public func updateComment(scheduleId: Int, commentId: Int, content: String) async throws -> CrewComment {
    let userID = try currentUserID()
    return try await requestComment(.update(userID: userID, scheduleID: scheduleId, commentID: commentId, content: content))
  }

  public func deleteComment(scheduleId: Int, commentId: Int) async throws {
    let userID = try currentUserID()
    do {
      try await CrewCommentAPI.delete(userID: userID, scheduleID: scheduleId, commentID: commentId).request()
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  // MARK: - private method

  private func requestComment(_ api: CrewCommentAPI) async throws -> CrewComment {
    do {
      guard let comment = try await api.request(CrewScheduleCommentDTO.self).toCrewComment() else {
        throw MercuryError(.failToDeserializedDataToJSON)
      }
      return comment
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

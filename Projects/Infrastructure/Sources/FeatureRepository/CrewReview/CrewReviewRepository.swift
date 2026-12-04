//
//  CrewReviewRepository.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

public final class CrewReviewRepository: CrewReviewRepositoriable {
  private let signInInformation = MercuryContainer.shared.resolve(SignInInformationReadable.self)

  public init() { }

  public func fetchReviews(leaderUserId: Int, cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewReview> {
    do {
      return try await CrewReviewAPI.leaderReviews(
        viewerUserID: signInInformation.userInfo?.id,
        leaderUserID: leaderUserId,
        cursor: cursor,
        size: size
      )
      .request(CrewCursorPageDTO<CrewReviewDTO>.self)
      .toPage { $0.toCrewReview() }
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func fetchMyReview(id: Int) async throws -> CrewReview {
    let userID = try currentUserID()
    return try await requestReview(.myReview(userID: userID, reviewID: id))
  }

  public func createReview(
    matchId: Int,
    rating: Double,
    content: String,
    visibility: CrewReviewVisibilityType
  ) async throws -> CrewReview {
    let userID = try currentUserID()
    let body: [String: Any] = [
      "crewMatchId": matchId,
      "rating": rating,
      "content": content,
      "visibility": visibility.rawValue
    ]
    return try await requestReview(.create(userID: userID, body: body))
  }

  public func updateReview(
    id: Int,
    rating: Double,
    content: String,
    visibility: CrewReviewVisibilityType
  ) async throws -> CrewReview {
    let userID = try currentUserID()
    let body: [String: Any] = [
      "rating": rating,
      "content": content,
      "visibility": visibility.rawValue
    ]
    return try await requestReview(.update(userID: userID, reviewID: id, body: body))
  }

  public func replyToReview(id: Int, content: String) async throws -> CrewReview {
    let userID = try currentUserID()
    return try await requestReview(.reply(userID: userID, reviewID: id, content: content))
  }

  // MARK: - private method

  private func requestReview(_ api: CrewReviewAPI) async throws -> CrewReview {
    do {
      guard let review = try await api.request(CrewReviewDTO.self).toCrewReview() else {
        throw MercuryError(.failToDeserializedDataToJSON)
      }
      return review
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

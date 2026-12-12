//
//  CrewCommunityRepository.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

public final class CrewCommunityRepository: CrewCommunityRepositoriable {
  private let signInInformation = MercuryContainer.shared.resolve(SignInInformationReadable.self)

  public init() { }

  public func reportContent(
    targetType: CrewContentReportTargetType,
    targetId: Int,
    reason: CrewContentReportReasonType,
    note: String?
  ) async throws {
    let userID = try currentUserID()
    var body: [String: Any] = [
      "targetType": targetType.rawValue,
      "targetId": targetId,
      "reason": reason.rawValue
    ]
    body["note"] = note
    do {
      try await CrewCommunityAPI.report(userID: userID, body: body).request()
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func fetchBlockedUsers(cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewUserBlock> {
    let userID = try currentUserID()
    do {
      return try await CrewCommunityAPI.blocks(userID: userID, cursor: cursor, size: size)
        .request(CrewCursorPageDTO<CrewUserBlockDTO>.self)
        .toPage { $0.toCrewUserBlock() }
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func blockUser(targetUserId: Int) async throws -> CrewUserBlock {
    let userID = try currentUserID()
    do {
      guard let block = try await CrewCommunityAPI.block(userID: userID, targetUserID: targetUserId)
        .request(CrewUserBlockDTO.self)
        .toCrewUserBlock() else {
        throw MercuryError(.failToDeserializedDataToJSON)
      }
      return block
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func unblockUser(targetUserId: Int) async throws {
    let userID = try currentUserID()
    do {
      try await CrewCommunityAPI.unblock(userID: userID, targetUserID: targetUserId).request()
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  // MARK: - private method

  private func currentUserID() throws -> Int {
    guard let userID = signInInformation.userInfo?.id else {
      throw MercuryError(.notFoundUser)
    }
    return userID
  }
}

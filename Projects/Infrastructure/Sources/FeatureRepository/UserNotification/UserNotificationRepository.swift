//
//  UserNotificationRepository.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import Networking

public final class UserNotificationRepository: UserNotificationRepositoriable {
  private let signInInformation = MercuryContainer.shared.resolve(SignInInformationReadable.self)

  public init() { }

  public func fetchNotifications() async throws -> [UserNotification] {
    let userID = try currentUserID()
    do {
      return try await UserNotificationAPI.list(userID: userID)
        .request([UserNotificationDTO].self)
        .compactMap { $0.toUserNotification() }
    } catch {
      throw CrewErrorMapper.map(error)
    }
  }

  public func fetchUnreadCount() async throws -> Int {
    let userID = try currentUserID()
    do {
      return try await UserNotificationAPI.unreadCount(userID: userID).request(Int.self)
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

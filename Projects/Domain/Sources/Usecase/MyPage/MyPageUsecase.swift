//
//  UserProfileUsecase.swift
//  Domain
//
//  Created by 최수훈 on 11/1/25.
//

import Foundation

public class MyPageUsecase: MyPageUsecasable {

  private let fetcher: UerProfileFetcher
  private let mailManager: MailManagerable
  private let repository: MyPageRepositoriable

  public init(
    repository: MyPageRepositoriable,
    mailManager: MailManagerable
  ) {
    self.fetcher = UerProfileFetcher(repository: repository)
    self.mailManager = mailManager
    self.repository = repository
  }
  
  public func fetchUserProfile() async throws -> UserProfileInfo {
    return try await self.fetcher.fetchProfile()
  }
  
  public func openMail(recipent: String, title: String, body: String) async throws {
    self.mailManager.openMail(
      recipient: recipent,
      title: title,
      body: body
    )
  }

  public func changeNickname(_ nickname: String) async throws -> UserProfileInfo {
    try await self.repository.changeNickname(nickname)
  }
}

actor UerProfileFetcher {
  let repository: MyPageRepositoriable
  
  init(repository: MyPageRepositoriable) {
    self.repository = repository
  }
  
  func fetchProfile() async throws  -> UserProfileInfo {
    let fetchUserProfile = try await repository.fetchUserProfile()
    return fetchUserProfile
  }
}

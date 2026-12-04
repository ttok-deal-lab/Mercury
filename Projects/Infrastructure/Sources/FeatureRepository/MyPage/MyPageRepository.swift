//
//  UserProfileRepository.swift
//  Infrastructure
//
//  Created by 최수훈 on 10/30/25.
//

import Foundation

import AppFoundation
import Networking
import Domain

public final class MyPageRepository: MyPageRepositoriable {
  @LazyInject private var userProfileManager: UserProfileManagable
  private var signininformationManager = MercuryContainer.shared.resolve(SignInInformationReadable.self)
  
  private var accessToken: UserAccessToken?
  
  public init() { }
  
  public func fetchUserProfile() async throws -> UserProfileInfo {
    guard let userID = signininformationManager.userInfo?.id else {
      throw MercuryError(.notFoundUser)
    }
    let userProfileInfoDTO = try await UserProfileAPI.userProfile(userID: userID)
      .request(UserProfileInfoDTO.self)
    let userProfile = userProfileInfoDTO.toUserProfileInfo()
    return userProfile
    
    
  }
  
  public func changeNickname(_ nickname: String) async throws -> UserProfileInfo {
    guard let userID = signininformationManager.userInfo?.id else {
      throw MercuryError(.notFoundUser)
    }
    do {
      return try await UserProfileAPI.changeNickname(userID: userID, nickname: nickname)
        .request(UserProfileInfoDTO.self)
        .toUserProfileInfo()
    } catch {
      // 형식(NICKNAME_INVALID), 중복(NICKNAME_DUPLICATED)을 화면이 코드로 나눌 수 있게 바꾼다.
      throw CrewErrorMapper.map(error)
    }
  }

  public func userProfile(userId: Int) async throws {
    let userProfileInfoDTO = try await UserProfileAPI.userProfile(
      userID: userId
    ).request(UserProfileInfoDTO.self)
    self.userProfileManager.setUserProfile(userProfileInfoDTO.toUserProfileInfo())
  }
  
}

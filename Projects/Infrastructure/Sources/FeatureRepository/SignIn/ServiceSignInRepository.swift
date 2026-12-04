//
//  SignInClient.swift
//  Infrastructure
//
//  Created by 송하민 on 1/12/25.
//

import Foundation

import AppFoundation
import Domain
import Networking

public final class ServiceSignInRepository: ServiceSignInRepositorable {
  @LazyInject private var userInfoManager: UserInfoManagable
  @LazyInject private var accessTokenManager: AccessTokenManagable
  
  public init() { }
  
  public func signIn(oauthProvider: OauthProvider, oauthSignInToken: OauthSignInToken) async throws {
    try await authenticate(AuthAPI.signIn(
      provider: oauthProvider.rawValue,
      idToken: oauthSignInToken
    ))
  }

  public func reactivate(oauthProvider: OauthProvider, oauthSignInToken: OauthSignInToken) async throws {
    try await authenticate(AuthAPI.reactivate(
      provider: oauthProvider.rawValue,
      idToken: oauthSignInToken
    ))
  }

  // MARK: - private method

  private func authenticate(_ api: AuthAPI) async throws {
    let userInfoDTO: UserInfoDTO
    do {
      userInfoDTO = try await api.request(UserInfoDTO.self)
    } catch {
      // 휴면 계정은 403 USER_DORMANT 로 온다. 화면이 휴면 해제 팝업을 띄울 수 있게 코드로 바꾼다.
      throw CrewErrorMapper.map(error)
    }
    // 정지 계정도 로그인은 되지만 토큰을 저장하면 바로 메인 화면으로 넘어가므로 저장하지 않고 정지 안내만 넘긴다.
    guard !userInfoDTO.isSuspended else {
      throw UserSuspendedError(suspension: userInfoDTO.toUserSuspension())
    }
    self.userInfoManager.setUserInfo(userInfoDTO.toUserInformation())
    self.accessTokenManager.setAccessToken(userInfoDTO.toUserAccessToken())
  }
  
}

//
//  SignInClient.swift
//  Domain
//
//  Created by 송하민 on 1/12/25.
//


import Foundation

import AppFoundation

public protocol ServiceSignInRepositorable: Sendable {
  /// 실패: 휴면 계정이면 CrewServerError(userDormant, 403), 정지 계정이면 UserSuspendedError
  func signIn(oauthProvider: OauthProvider, oauthSignInToken: OauthSignInToken) async throws
  /// 휴면 해제 후 로그인. 로그인 때와 같은 id_token 을 보낸다.
  func reactivate(oauthProvider: OauthProvider, oauthSignInToken: OauthSignInToken) async throws
}

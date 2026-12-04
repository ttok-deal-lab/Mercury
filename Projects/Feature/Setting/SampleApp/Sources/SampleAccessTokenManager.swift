//
//  SampleAccessTokenManager.swift
//  SettingSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation
import Combine

import AppFoundation
import Domain

/// 설정 화면이 @Inject 로 꺼내는 토큰 관리자. 샘플앱은 로그인하지 않으니 아무것도 하지 않는다.
final class SampleAccessTokenManager: AccessTokenManagable, AccessTokenInvalidatable {
  let tokenInfoStream = CurrentValueSubject<UserAccessToken?, Never>(nil)

  func setAccessToken(_ accessToken: UserAccessToken?) {
    tokenInfoStream.send(accessToken)
  }

  func removeAccessToken() {
    tokenInfoStream.send(nil)
  }

  func invalidateAccessToken() {
    tokenInfoStream.send(nil)
  }
}

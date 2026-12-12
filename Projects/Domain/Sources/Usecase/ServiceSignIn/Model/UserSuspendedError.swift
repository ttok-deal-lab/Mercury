//
//  UserSuspendedError.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 정지된 계정으로 로그인했을 때 (C12). 서버는 로그인을 받아 주지만 앱은 토큰을 저장하지 않고 정지 안내만 띄운다.
public struct UserSuspendedError: Error, Sendable, Equatable {
  public let suspension: UserSuspension

  public init(suspension: UserSuspension) {
    self.suspension = suspension
  }
}

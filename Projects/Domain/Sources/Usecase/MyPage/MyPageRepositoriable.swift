//
//  UserProfileRepositoriable.swift
//  Domain
//
//  Created by 최수훈 on 10/30/25.
//

import Foundation

import Combine

public protocol MyPageRepositoriable {
  func fetchUserProfile() async throws -> UserProfileInfo
  /// 닉네임 변경. 바뀐 유저 정보를 돌려준다.
  /// 실패: CrewServerError(nicknameInvalid 400, nicknameDuplicated 409)
  func changeNickname(_ nickname: String) async throws -> UserProfileInfo
}

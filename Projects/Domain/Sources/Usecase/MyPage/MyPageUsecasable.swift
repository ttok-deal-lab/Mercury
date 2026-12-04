//
//  UserProfileUsecasable.swift
//  Domain
//
//  Created by 최수훈 on 11/1/25.
//

import Foundation

public protocol MyPageUsecasable {
  func fetchUserProfile() async throws -> UserProfileInfo
  func openMail(recipent: String, title: String, body: String) async throws
  /// 닉네임 변경 (D0-1). 바뀐 유저 정보를 돌려준다.
  /// 실패: CrewServerError(nicknameInvalid 400, nicknameDuplicated 409)
  func changeNickname(_ nickname: String) async throws -> UserProfileInfo
}

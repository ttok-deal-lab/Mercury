//
//  SampleMyPageUsecase.swift
//  MyPageSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 프로필과 닉네임 변경. 바꾼 닉네임은 다음 프로필 조회에 그대로 나와 '저장 뒤 프로필 갱신' 을 확인할 수 있다.
/// 닉네임에 taken 이 들어가면 중복(409), badword 가 들어가면 금칙어(400)로 거절한다.
final class SampleMyPageUsecase: MyPageUsecasable, @unchecked Sendable {
  static let shared = SampleMyPageUsecase()

  private var profile = UserProfileInfo(
    id: 1,
    provider: .kakao,
    email: "haeri@example.com",
    name: "최해리",
    status: .active,
    nickname: "해리"
  )

  func fetchUserProfile() async throws -> UserProfileInfo {
    profile
  }

  func openMail(recipent: String, title: String, body: String) async throws { }

  func changeNickname(_ nickname: String) async throws -> UserProfileInfo {
    try await Task.sleep(for: .milliseconds(300))
    let lowercased = nickname.lowercased()
    if lowercased.contains("taken") {
      throw CrewServerError(code: .nicknameDuplicated, statusCode: 409)
    }
    if lowercased.contains("badword") {
      throw CrewServerError(code: .nicknameInvalid, statusCode: 400)
    }
    profile = UserProfileInfo(
      id: profile.id,
      provider: profile.provider,
      email: profile.email,
      name: profile.name,
      status: profile.status,
      nickname: nickname
    )
    return profile
  }
}

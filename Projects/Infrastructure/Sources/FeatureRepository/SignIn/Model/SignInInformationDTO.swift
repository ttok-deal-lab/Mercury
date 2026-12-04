//
//  UserInfoDTO.swift
//  AppFoundation
//
//  Created by 송하민 on 1/12/25.
//

import Foundation

import Domain

struct UserInfoDTO: Codable, Sendable {
  var user: SignInUserInfoDTO
  var token: SignInTokenInfoDTO
  
  init(from decoder: any Decoder) throws {
    let container = try decoder.container(keyedBy: CodingKeys.self)
    self.user = try container.decode(SignInUserInfoDTO.self, forKey: .user)
    self.token = try container.decode(SignInTokenInfoDTO.self, forKey: .token)
  }
  
  func toUserAccessToken() -> UserAccessToken {
    return .init(
      value: self.token.accessToken
    )
  }
  
  func toUserInformation() -> UserInformation {
    return .init(
      id: self.user.id,
      email: self.user.email,
      name: self.user.name,
      status: UserStatus(rawValue: self.user.status)
    )
  }

  /// 정지 계정이면 정지 안내 (C12)
  var isSuspended: Bool {
    user.status == "SUSPENDED"
  }

  func toUserSuspension() -> UserSuspension {
    UserSuspension(
      reason: user.statusReason,
      suspendedAt: CrewDateFormat.parseDateTime(user.suspension?.suspendedAt),
      cancelledScheduleCount: user.suspension?.cancelledScheduleCount ?? 0,
      cancelledMatchCount: user.suspension?.cancelledMatchCount ?? 0
    )
  }
}

struct SignInUserInfoDTO: Codable, Sendable {
  let id: Int
  let email: String
  let name: String
  let provider: String
  let status: String
  /// 정지 사유 (정지일 때만)
  let statusReason: String?
  /// 정지 안내 (정지 계정의 로그인에만)
  let suspension: UserSuspensionDTO?

  init(from decoder: any Decoder) throws {
    let container = try decoder.container(keyedBy: CodingKeys.self)
    self.id = try container.decode(Int.self, forKey: .id)
    // 카카오 이메일 제공 미동의 시 서버가 빈 값 또는 필드 누락으로 응답할 수 있다.
    self.email = try container.decodeIfPresent(String.self, forKey: .email) ?? ""
    self.name = try container.decode(String.self, forKey: .name)
    self.provider = try container.decode(String.self, forKey: .provider)
    self.status = try container.decode(String.self, forKey: .status)
    self.statusReason = try container.decodeIfPresent(String.self, forKey: .statusReason)
    self.suspension = try container.decodeIfPresent(UserSuspensionDTO.self, forKey: .suspension)
  }
}

struct SignInTokenInfoDTO: Codable, Sendable {
  let accessToken: String
  
  init(from decoder: any Decoder) throws {
    let container = try decoder.container(keyedBy: CodingKeys.self)
    self.accessToken = try container.decode(String.self, forKey: .accessToken)
  }
}

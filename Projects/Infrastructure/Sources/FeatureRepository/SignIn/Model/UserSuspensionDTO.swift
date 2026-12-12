//
//  UserSuspensionDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// OpenAPI `UserSuspension`. 정지 계정의 로그인 응답(user.suspension)에만 온다.
struct UserSuspensionDTO: Codable, Sendable {
  let suspendedAt: String?
  let cancelledScheduleCount: Int?
  let cancelledMatchCount: Int?
}

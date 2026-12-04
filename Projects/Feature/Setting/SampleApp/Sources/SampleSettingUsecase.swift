//
//  SampleSettingUsecase.swift
//  SettingSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 탈퇴는 실제로 하지 않는다. 늘 409 CREW_IN_PROGRESS 로 막아 역할별 팝업(C11)을 확인한다.
/// 실행 인자 `-signOutRole leader` 면 크루장(운영 중 3건), 아니면 크루원(참여 중 3건)
final class SampleSettingUsecase: SettingUsecasable, @unchecked Sendable {
  static let shared = SampleSettingUsecase()

  func signOut() async throws {
    try await Task.sleep(for: .milliseconds(200))
    let role: CrewInProgressRoleType = UserDefaults.standard.string(forKey: "signOutRole") == "leader" ? .leader : .member
    throw CrewServerError(
      code: .crewInProgress,
      statusCode: 409,
      inProgress: CrewInProgressDetail(role: role, count: 3)
    )
  }

  func logout() async throws { }
}

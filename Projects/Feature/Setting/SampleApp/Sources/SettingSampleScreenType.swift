//
//  SettingSampleScreenType.swift
//  SettingSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Router

/// 샘플앱 카탈로그 한 줄. rawValue 는 실행 인자 `-catalog <id>` 로 바로 열 때 쓴다 (maestro 스크린샷).
enum SettingSampleScreenType: String, CaseIterable, Identifiable {
  case settings
  case blockedUsers = "blocked"
  case signOut = "signout"

  var id: String { rawValue }

  var title: String {
    switch self {
    case .settings: "B1-6 설정"
    case .blockedUsers: "B1-7 차단한 사용자"
    case .signOut: "C11 탈퇴 (늘 409 로 막힘)"
    }
  }

  /// 설정 목록 위로 올릴 화면. 설정 목록은 루트라 nil
  var route: SettingRoute.Route? {
    switch self {
    case .settings: nil
    case .blockedUsers: .blockedUsers
    case .signOut: .signOut
    }
  }
}

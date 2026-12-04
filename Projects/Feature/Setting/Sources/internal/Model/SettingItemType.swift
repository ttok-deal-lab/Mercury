//
//  SettingItemType.swift
//  MyPage
//
//  Created by 최수훈 on 11/6/25.
//

import Foundation
import UIComponent

enum SettingItemType: CaseIterable {
//  case notification // MARK: - 1차 MVP 이후
  case blockedUsers
  case terms
  case settingLogout
  case signOut

  var title: String {
    switch self {
//    case .notification: L10n.settingNotificationManage
    case .blockedUsers: L10n.crewBlockedTitle
    case .terms: L10n.settingTerms
    case .settingLogout: L10n.settingLogout
    case .signOut: L10n.settingSignout
    }
  }

  /// 아래에 구역 간격(10)을 두는 행 (B1-6: 차단한 사용자 / 서비스 약관 / 로그아웃, 탈퇴하기)
  var hasSectionGapBelow: Bool {
    switch self {
    case .blockedUsers, .terms: true
    case .settingLogout, .signOut: false
    }
  }
}

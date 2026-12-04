//
//  SampleAppConfigService.swift
//  SettingSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 설정 화면의 앱 버전 줄. 최신 버전을 높게 두어 '업데이트하기' 가 보이게 한다 (B1-6 와이어와 같게).
struct SampleAppConfigService: AppConfigService {
  let minVersion = "1.0.0"
  let latestVersion = "99.0.0"

  func fetchConfig() async throws { }
}

//
//  SampleRootScreenType.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

import Report

/// 샘플 앱의 NavigationStack 맨 아래에 놓는 화면
enum SampleRootScreenType: Hashable {
  case catalog
  /// 임장크루 탭 (앱에서는 탭 루트라 라우트가 없다). true 면 크루장도 크루원도 아닌 사용자로 본다.
  case reportTab(isNeitherLeaderNorMember: Bool)
  case gallery(ReportDebugGalleryPageType)
  /// 매물 상세(A11) 흉내와 임장크루 섹션
  case propertyDetail(salesID: Int)
}

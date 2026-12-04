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
  /// 임장크루 탭 (앱에서는 탭 루트라 라우트가 없다)
  case reportTab
  case gallery(ReportDebugGalleryPageType)
}

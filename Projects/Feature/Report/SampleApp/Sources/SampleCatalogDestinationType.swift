//
//  SampleCatalogDestinationType.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

import Router

enum SampleCatalogDestinationType {
  /// 루트 화면을 바꾼다.
  case root(SampleRootScreenType)
  /// 카탈로그 위로 화면을 올린다.
  case route(FeatureRoute)
}

//
//  CrewReportPriceType.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루장 보고서를 산 가격 종류
public enum CrewReportPriceType: String, Sendable, CaseIterable {
  /// 크루원 할인가
  case member = "MEMBER"
  /// 정가
  case list = "LIST"
}

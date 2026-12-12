//
//  CrewProductType.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public enum CrewProductType: String, Sendable, CaseIterable {
  /// 참가비
  case participation = "PARTICIPATION"
  /// 크루장 보고서 구매
  case reportPurchase = "REPORT_PURCHASE"
}

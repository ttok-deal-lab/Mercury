//
//  ReportCrewFeeRange.swift
//  Report
//
//  Created by 최수훈 on 10/25/26.
//

import Foundation

import AppFoundation
import UIComponent

/// 참가비 필터 범위. 0원 ~ 10만원 이상, 1만원 단위. 상한이 끝값이면 상한 없음이다.
struct ReportCrewFeeRange: Equatable {
  static let bounds = 0...100_000
  static let step = 10_000
  static let all = ReportCrewFeeRange(lower: bounds.lowerBound, upper: bounds.upperBound)

  let lower: Int
  let upper: Int

  var isAll: Bool {
    self == Self.all
  }

  var minPrice: Int? {
    lower > Self.bounds.lowerBound ? lower : nil
  }

  var maxPrice: Int? {
    upper < Self.bounds.upperBound ? upper : nil
  }

  /// 필터 칩 이름. 예) 무료 · 3만원 이하 · 1만원 ~ 5만원
  var title: String {
    if upper == 0 { return L10n.reportCrewListFree }
    if lower == Self.bounds.lowerBound { return L10n.reportCrewListFeeUnder(upper.toKoreanFullWon) }
    if upper == Self.bounds.upperBound { return L10n.reportCrewListFeeOver(lower.toKoreanFullWon) }
    return L10n.reportCrewListRange(lower.toKoreanFullWon, upper.toKoreanFullWon)
  }
}

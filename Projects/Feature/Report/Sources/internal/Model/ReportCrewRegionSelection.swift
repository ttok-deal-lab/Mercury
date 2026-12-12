//
//  ReportCrewRegionSelection.swift
//  Report
//
//  Created by 최수훈 on 10/25/26.
//

import Foundation

import UIComponent

/// 지역 필터에서 고른 한 칸. district 가 nil 이면 시·도 전체다.
struct ReportCrewRegionSelection: Hashable, Identifiable {
  let provinceID: String
  let provinceName: String
  let districtID: String?
  let districtName: String?

  var id: String {
    [provinceID, districtID].compactMap { $0 }.joined(separator: "-")
  }

  /// 선택 칩 · 필터 칩에 쓰는 이름. 예) 서울특별시 관악구
  var displayName: String {
    [provinceName, districtName].compactMap { $0 }.joined(separator: " ")
  }

  /// 필터 칩에는 시·군·구만 짧게 보여준다.
  var shortName: String {
    districtName ?? provinceName
  }

  /// 지역 시트 선택 칩. 예) 서울 관악구 · 경기 전체
  var chipName: String {
    [CrewFormat.shortProvinceName(provinceName), districtName ?? L10n.reportCrewListRegionAll].joined(separator: " ")
  }
}

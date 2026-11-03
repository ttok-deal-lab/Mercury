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
    [Self.shortProvinceName(provinceName), districtName ?? L10n.reportCrewListRegionAll].joined(separator: " ")
  }

  /// 행정구역 이름을 두 글자 약칭으로 줄인다. 예) 서울특별시 → 서울, 충청북도 → 충북
  private static func shortProvinceName(_ name: String) -> String {
    let doAbbreviations = [
      "충청북도": "충북", "충청남도": "충남",
      "전라북도": "전북", "전북특별자치도": "전북", "전라남도": "전남",
      "경상북도": "경북", "경상남도": "경남"
    ]
    if let abbreviation = doAbbreviations[name] {
      return abbreviation
    }
    for suffix in ["특별자치시", "특별자치도", "특별시", "광역시", "도"] where name.hasSuffix(suffix) && name.count > suffix.count {
      return String(name.dropLast(suffix.count))
    }
    return name
  }
}

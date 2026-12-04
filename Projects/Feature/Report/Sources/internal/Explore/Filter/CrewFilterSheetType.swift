//
//  CrewFilterSheetType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 필터 칩과 정렬 버튼이 여는 시트
enum CrewFilterSheetType: String, Identifiable {
  case sort
  case region
  case fee
  case visitDate

  var id: String { rawValue }
}

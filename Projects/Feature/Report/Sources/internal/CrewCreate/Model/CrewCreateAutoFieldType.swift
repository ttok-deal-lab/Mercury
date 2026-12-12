//
//  CrewCreateAutoFieldType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 찜한 물건으로 자동 입력한 항목. 크루장이 고치면 자동 표시가 사라진다.
enum CrewCreateAutoFieldType: Hashable {
  case title
  case region
  case scheduleDate
  case recruitEnd
  /// 크루 소개의 물건 요약 (E4)
  case description
}

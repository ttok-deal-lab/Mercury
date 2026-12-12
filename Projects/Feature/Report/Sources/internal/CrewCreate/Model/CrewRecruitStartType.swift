//
//  CrewRecruitStartType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 모집 시작 방식 (E3)
enum CrewRecruitStartType {
  /// 모집 시작하기를 누르면 바로 모집
  case immediate
  /// 정한 날 0시부터 모집. 그 전까지는 모집예정으로 보인다.
  case reserved
}

//
//  CrewLeaderApplyFieldType.swift
//  Report
//
//  Created by 최수훈 on 10/10/26.
//

import Foundation

/// 크루장 신청 폼에서 키보드 '다음' 으로 옮겨 다니는 입력 칸
enum CrewLeaderApplyFieldType: Hashable {
  case name
  case introduction
  case link(UUID)
  case contact
  case career
  case certification
}

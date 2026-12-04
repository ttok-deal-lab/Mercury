//
//  CrewManageMemberItem.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루원 한 줄 (E6-1, E6-2, E6-5, E6-8): 닉네임, 인원과 상태 문구, 오른쪽 라벨
struct CrewManageMemberItem: Identifiable, Equatable {
  let id: Int
  let name: String
  /// 예) 2명
  let countText: String
  let detail: CrewManageMemberDetailType
  let badge: CrewManageMemberBadgeType?
}

//
//  CrewLeaderProfileTabType.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루장 프로필의 크루 목록 탭
public enum CrewLeaderProfileTabType: String, Sendable, CaseIterable {
  /// 모집중
  case recruiting = "RECRUITING"
  /// 완료된 임장
  case completed = "COMPLETED"
}

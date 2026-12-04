//
//  CrewScheduleRegion.swift
//  Domain
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

/// 크루 검색의 지역 조건 한 칸. city, district 가 nil 이면 그 위 단위 전체다.
public struct CrewScheduleRegion: Sendable, Hashable {
  /// 시/도
  public let province: String
  /// 시/군/구
  public let city: String?
  /// 동/읍/면
  public let district: String?
  
  public init(province: String, city: String? = nil, district: String? = nil) {
    self.province = province
    self.city = city
    self.district = district
  }
}

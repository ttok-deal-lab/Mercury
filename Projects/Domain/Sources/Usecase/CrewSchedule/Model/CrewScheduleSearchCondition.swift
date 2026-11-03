//
//  CrewScheduleSearchCondition.swift
//  Domain
//
//  Created by 최수훈 on 10/25/26.
//

import Foundation

/// 크루 검색 조건. nil 인 값은 조건에서 뺀다. 지역은 서버가 정확히 일치하는 값 하나만 받는다.
public struct CrewScheduleSearchCondition: Sendable, Equatable {
  public var province: String?
  public var city: String?
  public var district: String?
  public var fromDate: Date?
  public var toDate: Date?
  public var minPrice: Int?
  public var maxPrice: Int?
  public var order: CrewScheduleOrderType

  public init(
    province: String? = nil,
    city: String? = nil,
    district: String? = nil,
    fromDate: Date? = nil,
    toDate: Date? = nil,
    minPrice: Int? = nil,
    maxPrice: Int? = nil,
    order: CrewScheduleOrderType = .recent
  ) {
    self.province = province
    self.city = city
    self.district = district
    self.fromDate = fromDate
    self.toDate = toDate
    self.minPrice = minPrice
    self.maxPrice = maxPrice
    self.order = order
  }
}

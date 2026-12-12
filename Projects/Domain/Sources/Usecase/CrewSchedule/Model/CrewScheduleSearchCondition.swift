//
//  CrewScheduleSearchCondition.swift
//  Domain
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

/// 크루 검색 조건. 비어 있거나 nil 인 값은 조건에서 뺀다.
public struct CrewScheduleSearchCondition: Sendable, Equatable {
  /// 지역 여러 칸은 OR 로 묶인다.
  public var regions: [CrewScheduleRegion]
  /// 임장일 범위
  public var fromDate: Date?
  public var toDate: Date?
  /// 참가비 범위(원)
  public var minPrice: Int?
  public var maxPrice: Int?
  /// 지역 이름, 크루 제목, 크루장 이름. 있으면 성사 크루도 결과에 포함된다.
  public var keyword: String?
  /// true 면 모집예정 크루도 포함한다. 기본은 모집 중만.
  public var includeUpcoming: Bool
  /// nil 이면 서버 기본값: keyword 가 있으면 정확도순, 없으면 마감 임박순
  public var order: CrewScheduleOrderType?

  public init(
    regions: [CrewScheduleRegion] = [],
    fromDate: Date? = nil,
    toDate: Date? = nil,
    minPrice: Int? = nil,
    maxPrice: Int? = nil,
    keyword: String? = nil,
    includeUpcoming: Bool = false,
    order: CrewScheduleOrderType? = nil
  ) {
    self.regions = regions
    self.fromDate = fromDate
    self.toDate = toDate
    self.minPrice = minPrice
    self.maxPrice = maxPrice
    self.keyword = keyword
    self.includeUpcoming = includeUpcoming
    self.order = order
  }
}

//
//  CrewSchedulePrefill.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 찜한 물건으로 채운 모집 글 입력값. 서버에 저장되지 않는 제안이다.
public struct CrewSchedulePrefill: Sendable, Equatable {
  /// 자동 입력에 쓴 물건 (방문 순서)
  public let propertyIds: [Int]
  /// 매각됐거나 없어 뺀 물건
  public let excludedPropertyIds: [Int]
  public let title: String?
  public let province: String?
  public let city: String?
  public let district: String?
  /// 가장 빠른 매각기일
  public let earliestSalesDate: Date?
  /// 임장일 제안. 모집 기간이 3일이 안 되면 nil
  public let scheduleDate: Date?
  /// 모집 마감 제안 (임장일 3일 전 24:00)
  public let recruitEndAt: Date?
  /// 크루 소개에 넣을 물건 요약
  public let description: String?

  public init(
    propertyIds: [Int],
    excludedPropertyIds: [Int],
    title: String?,
    province: String?,
    city: String?,
    district: String?,
    earliestSalesDate: Date?,
    scheduleDate: Date?,
    recruitEndAt: Date?,
    description: String?
  ) {
    self.propertyIds = propertyIds
    self.excludedPropertyIds = excludedPropertyIds
    self.title = title
    self.province = province
    self.city = city
    self.district = district
    self.earliestSalesDate = earliestSalesDate
    self.scheduleDate = scheduleDate
    self.recruitEndAt = recruitEndAt
    self.description = description
  }
}

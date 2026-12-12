//
//  CrewLeaderReport.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루장 보고서 (판매). 가격과 구매 여부는 보는 사람 기준이고 파일은 구매한 뒤에 열 수 있다.
public struct CrewLeaderReport: Sendable, Identifiable, Equatable {
  public let id: Int
  public let crewScheduleId: Int
  /// 크루 제목 (매물 상세의 크루장 보고서 카드)
  public let scheduleTitle: String?
  public let crewLeaderUserId: Int
  public let leaderName: String?
  /// 대상 물건. nil 이면 그 밖의 임장 대상
  public let propertyId: Int?
  /// 대상 이름: 물건 이름 또는 그 밖의 임장 대상
  public let targetName: String?
  public let title: String
  /// 구매 전에도 보이는 소개
  public let previewText: String?
  public let likeCount: Int
  /// 정가
  public let price: Int
  /// 크루원 할인가
  public let memberPrice: Int
  /// 보는 사람에게 적용되는 가격
  public let applicablePrice: Int
  public let isPurchased: Bool
  public let isLiked: Bool
  public let createdAt: Date?
  /// 원본 쪽 수. 모르면 nil
  public let pageCount: Int?
  /// 미리보기 쪽 수. 0 이면 미리보기가 없다.
  public let previewPageCount: Int
  public let fileName: String?
  /// 파일 크기(바이트)
  public let fileSize: Int?
  /// 판매 현황 (올린 크루장만)
  public let sales: CrewReportSales?

  /// 크루원 할인가가 적용되는 사람인지
  public var isMemberPriceApplied: Bool {
    applicablePrice < price
  }

  public init(
    id: Int,
    crewScheduleId: Int,
    scheduleTitle: String?,
    crewLeaderUserId: Int,
    leaderName: String?,
    propertyId: Int?,
    targetName: String?,
    title: String,
    previewText: String?,
    likeCount: Int,
    price: Int,
    memberPrice: Int,
    applicablePrice: Int,
    isPurchased: Bool,
    isLiked: Bool,
    createdAt: Date?,
    pageCount: Int?,
    previewPageCount: Int,
    fileName: String?,
    fileSize: Int?,
    sales: CrewReportSales?
  ) {
    self.id = id
    self.crewScheduleId = crewScheduleId
    self.scheduleTitle = scheduleTitle
    self.crewLeaderUserId = crewLeaderUserId
    self.leaderName = leaderName
    self.propertyId = propertyId
    self.targetName = targetName
    self.title = title
    self.previewText = previewText
    self.likeCount = likeCount
    self.price = price
    self.memberPrice = memberPrice
    self.applicablePrice = applicablePrice
    self.isPurchased = isPurchased
    self.isLiked = isLiked
    self.createdAt = createdAt
    self.pageCount = pageCount
    self.previewPageCount = previewPageCount
    self.fileName = fileName
    self.fileSize = fileSize
    self.sales = sales
  }
}

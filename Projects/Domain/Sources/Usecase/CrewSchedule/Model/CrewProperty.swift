//
//  CrewProperty.swift
//  Domain
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

/// 크루의 대상 물건 카드 (상세 응답). 홈 매물 목록 카드와 같은 내용에 방문 순서가 붙는다.
public struct CrewProperty: Sendable, Identifiable, Equatable {
  /// 매물 ID (sales.id)
  public let id: Int
  /// 방문 순서 (1부터)
  public let visitOrder: Int
  public let buildingName: String?
  public let address: String
  public let categories: [AuctionSalesCategory]
  /// 매각기일
  public let salesDate: Date?
  /// 감정가(원)
  public let appraisalPrice: Int
  public let pictureURL: URL?
  public let failBidCount: Int
  public let zzimCount: Int
  public let isVerified: Bool
  public let isSoldOut: Bool
  
  public init(
    id: Int,
    visitOrder: Int,
    buildingName: String?,
    address: String,
    categories: [AuctionSalesCategory],
    salesDate: Date?,
    appraisalPrice: Int,
    pictureURL: URL?,
    failBidCount: Int,
    zzimCount: Int,
    isVerified: Bool,
    isSoldOut: Bool
  ) {
    self.id = id
    self.visitOrder = visitOrder
    self.buildingName = buildingName
    self.address = address
    self.categories = categories
    self.salesDate = salesDate
    self.appraisalPrice = appraisalPrice
    self.pictureURL = pictureURL
    self.failBidCount = failBidCount
    self.zzimCount = zzimCount
    self.isVerified = isVerified
    self.isSoldOut = isSoldOut
  }
}

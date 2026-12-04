//
//  CrewCreatePropertyItem+Source.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

extension CrewCreatePropertyItem {
  /// 찜한 물건 (E2)
  init(_ item: InterestItem) {
    self.init(
      id: item.id,
      buildingName: item.salesBuildingName,
      address: item.salesAddress,
      categories: item.salesCategories,
      salesDate: item.salesDateTime,
      price: Self.price(item.appraisalPrice),
      pictureURL: item.salesPictures,
      failBidCount: item.failBidCount,
      isSoldOut: item.isSoldOut
    )
  }

  /// 물건 검색 결과 (E2-1)
  init(_ item: AuctionSalesItem) {
    self.init(
      id: item.id,
      buildingName: item.salesBuildingName,
      address: item.salesAddress,
      categories: item.salesCategories,
      salesDate: item.salesDateTime,
      price: Self.price(item.appraisalPrice),
      pictureURL: item.salesPictures,
      failBidCount: item.failBidCount,
      isSoldOut: item.isSoldOut
    )
  }

  /// 이어서 작성하는 크루에 이미 연결된 물건
  init(_ property: CrewProperty) {
    self.init(
      id: property.id,
      buildingName: property.buildingName,
      address: property.address,
      categories: property.categories,
      salesDate: property.salesDate,
      price: property.appraisalPrice,
      pictureURL: property.pictureURL,
      failBidCount: property.failBidCount,
      isSoldOut: property.isSoldOut
    )
  }

  // MARK: - private method

  /// 목록 API 는 감정가를 "496,000,000" 처럼 쉼표 넣은 글자로 준다.
  private static func price(_ text: String) -> Int {
    Int(text.filter(\.isNumber)) ?? 0
  }
}

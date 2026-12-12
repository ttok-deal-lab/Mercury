//
//  CrewPropertyDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

import Domain

/// 대상 물건 카드 (서버 CrewScheduleSalesCard): 홈 매물 목록 카드 필드에 visitOrder 가 붙는다.
struct CrewPropertyDTO: Decodable {
  let visitOrder: Int?
  let id: Int?
  let verified: Bool?
  let salesBuildingName: String?
  let salesAddress: String?
  let salesCategories: [String]?
  let salesDateTime: String?
  let appraisalPrice: Int?
  let salesPicture: String?
  let failBidCount: Int?
  let zzimCount: Int?
  let soldOut: Bool?
  
  func toCrewProperty() -> CrewProperty? {
    guard let id else { return nil }
    return CrewProperty(
      id: id,
      visitOrder: visitOrder ?? 0,
      buildingName: salesBuildingName?.nilIfEmpty,
      address: salesAddress ?? "",
      categories: (salesCategories ?? []).compactMap { AuctionSalesCategory.fromRawValue($0) },
      salesDate: CrewDateFormat.parseDateTime(salesDateTime),
      appraisalPrice: appraisalPrice ?? 0,
      pictureURL: salesPicture.flatMap { URL(string: $0) },
      failBidCount: failBidCount ?? 0,
      zzimCount: zzimCount ?? 0,
      isVerified: verified ?? false,
      isSoldOut: soldOut ?? false
    )
  }
}

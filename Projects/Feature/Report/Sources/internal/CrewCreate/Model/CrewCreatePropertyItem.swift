//
//  CrewCreatePropertyItem.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 크루 만들기에서 보여주는 대상 물건 한 줄. 찜한 물건, 물건 검색, 이어서 작성하는 크루의 물건을 같은 모양으로 맞춘다.
struct CrewCreatePropertyItem: Identifiable, Equatable {
  let id: Int
  let buildingName: String?
  /// 전체 주소. 예) 서울특별시 관악구 봉천동 123-4
  let address: String
  let categories: [AuctionSalesCategory]
  let salesDate: Date?
  /// 감정가(원)
  let price: Int
  let pictureURL: URL?
  let failBidCount: Int
  /// 매각된 물건은 새로 고를 수 없다.
  let isSoldOut: Bool

  /// 건물 이름이 없으면 주소로 부른다.
  var name: String {
    guard let buildingName, !buildingName.isEmpty else { return address }
    return buildingName
  }

  /// 예) 서울 관악구 봉천동
  var shortAddress: String {
    CrewAddressParts(address).shortText
  }

  /// 찜한 물건의 지역 칩. 예) 서울 관악구
  var regionName: String? {
    CrewAddressParts(address).shortRegionText
  }
}

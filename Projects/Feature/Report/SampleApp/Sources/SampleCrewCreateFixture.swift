//
//  SampleCrewCreateFixture.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 크루 만들기(E1~E5) 샘플 물건. 와이어프레임의 물건 이름, 감정가, 매각기일 D-n 과 같게 맞췄다.
enum SampleCrewCreateFixture {
  struct Property {
    let id: Int
    let name: String
    let address: String
    let category: AuctionSalesCategory
    let price: Int
    let saleInDays: Int
    let failBidCount: Int
    let isSoldOut: Bool
  }

  /// 찜한 물건 12개 (서울 관악구 8, 동작구 4). 3번째는 매각
  static let interests: [Property] = [
    Property(id: 7001, name: "봉천 두산아파트 104동", address: "서울특별시 관악구 봉천동 1714", category: .apartment, price: 496_000_000, saleInDays: 11, failBidCount: 1, isSoldOut: false),
    Property(id: 7002, name: "관악 푸르지오 2단지", address: "서울특별시 관악구 봉천동 1718", category: .apartment, price: 750_000_000, saleInDays: 16, failBidCount: 0, isSoldOut: false),
    Property(id: 7003, name: "신림 그린빌라", address: "서울특별시 관악구 신림동 1422", category: .villa, price: 123_000_000, saleInDays: 9, failBidCount: 2, isSoldOut: true),
    Property(id: 7004, name: "봉천 우성아파트", address: "서울특별시 관악구 봉천동 1720", category: .apartment, price: 384_000_000, saleInDays: 24, failBidCount: 1, isSoldOut: false),
    Property(id: 7005, name: "봉천 현대아파트", address: "서울특별시 관악구 봉천동 1722", category: .apartment, price: 520_000_000, saleInDays: 30, failBidCount: 0, isSoldOut: false),
    Property(id: 7006, name: "신림 한신휴플러스", address: "서울특별시 관악구 신림동 1650", category: .apartment, price: 610_000_000, saleInDays: 19, failBidCount: 1, isSoldOut: false),
    Property(id: 7007, name: "낙성대 현대홈타운", address: "서울특별시 관악구 봉천동 1700", category: .apartment, price: 580_000_000, saleInDays: 27, failBidCount: 0, isSoldOut: false),
    Property(id: 7008, name: "서림동 다세대", address: "서울특별시 관악구 신림동 1590", category: .multi_household, price: 210_000_000, saleInDays: 14, failBidCount: 3, isSoldOut: false),
    Property(id: 7009, name: "상도 래미안 3차", address: "서울특별시 동작구 상도동 512", category: .apartment, price: 890_000_000, saleInDays: 21, failBidCount: 0, isSoldOut: false),
    Property(id: 7010, name: "흑석 한강센트레빌", address: "서울특별시 동작구 흑석동 330", category: .apartment, price: 1_120_000_000, saleInDays: 35, failBidCount: 1, isSoldOut: false),
    Property(id: 7011, name: "사당 우성 2단지", address: "서울특별시 동작구 사당동 1150", category: .apartment, price: 640_000_000, saleInDays: 12, failBidCount: 0, isSoldOut: false),
    Property(id: 7012, name: "노량진 오피스텔", address: "서울특별시 동작구 노량진동 117", category: .office_tel, price: 230_000_000, saleInDays: 18, failBidCount: 2, isSoldOut: false)
  ]

  static func property(id: Int) -> Property? {
    interests.first { $0.id == id }
  }

  static func interestItem(_ property: Property) -> InterestItem {
    InterestItem(
      id: property.id,
      salesBuildingName: property.name,
      salesAddress: property.address,
      salesCategories: [property.category],
      salesDateTime: SampleCrewFixture.day(property.saleInDays, hour: 10),
      appraisalPrice: priceText(property.price),
      salesPictures: nil,
      failBidCount: property.failBidCount,
      zzimCount: 3,
      verified: false,
      isSoldOut: property.isSoldOut
    )
  }

  static func salesItem(_ property: Property) -> AuctionSalesItem {
    AuctionSalesItem(
      id: property.id,
      caseNumber: "2026타경\(property.id)",
      salesAddress: property.address,
      salesCategories: [property.category],
      salesBuildingName: property.name,
      salesDateTime: SampleCrewFixture.day(property.saleInDays, hour: 10),
      appraisalPrice: priceText(property.price),
      salesPictures: nil,
      failBidCount: property.failBidCount,
      zzimCount: 3,
      registerDate: SampleCrewFixture.day(-30),
      verified: false,
      isSoldOut: property.isSoldOut
    )
  }

  static func crewProperty(_ property: Property, order: Int) -> CrewProperty {
    CrewProperty(
      id: property.id,
      visitOrder: order,
      buildingName: property.name,
      address: property.address,
      categories: [property.category],
      salesDate: SampleCrewFixture.day(property.saleInDays, hour: 10),
      appraisalPrice: property.price,
      pictureURL: nil,
      failBidCount: property.failBidCount,
      zzimCount: 3,
      isVerified: false,
      isSoldOut: property.isSoldOut
    )
  }

  /// 서버 규칙과 같은 물건 요약 (이름, '최저가 ○, MM.DD(요일) 매각')
  static func summary(_ properties: [Property]) -> String {
    let formatter = DateFormatter()
    formatter.locale = Locale(identifier: "ko_KR")
    formatter.dateFormat = "MM.dd(E)"
    let lines = properties.enumerated().map { index, property in
      let date = formatter.string(from: SampleCrewFixture.day(property.saleInDays))
      return "\(index + 1). \(property.name)\n- 최저가 \(manWon(property.price)), \(date) 매각"
    }
    return (["■ 대상 물건"] + lines).joined(separator: "\n")
  }

  // MARK: - private method

  private static func priceText(_ price: Int) -> String {
    let formatter = NumberFormatter()
    formatter.numberStyle = .decimal
    return formatter.string(from: NSNumber(value: price)) ?? String(price)
  }

  /// 예) 4억 9,600만원
  private static func manWon(_ price: Int) -> String {
    let eok = price / 100_000_000
    let man = (price % 100_000_000) / 10_000
    let formatter = NumberFormatter()
    formatter.numberStyle = .decimal
    let manText = man > 0 ? "\(formatter.string(from: NSNumber(value: man)) ?? String(man))만" : ""
    return [eok > 0 ? "\(eok)억" : nil, manText.isEmpty ? nil : manText].compactMap { $0 }.joined(separator: " ") + "원"
  }
}

//
//  SampleAuctionListUsecase.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 샘플앱용 경매 물건 검색. 이름이나 주소에 검색어가 든 샘플 물건을 준다 (한 번에 모두).
final class SampleAuctionListUsecase: AuctionSalesListUsecasable, @unchecked Sendable {
  static let shared = SampleAuctionListUsecase()

  func fetchAuctionSales(filter: CurrentAuctionFilter?) async throws -> (auctionCount: Int?, items: [AuctionSalesItem]) {
    let keyword = filter?.keyword ?? ""
    let matched = SampleCrewCreateFixture.interests
      .filter { keyword.isEmpty || $0.name.contains(keyword) || $0.address.contains(keyword) }
      .map(SampleCrewCreateFixture.salesItem)
    return (matched.count, matched)
  }

  func fetchNextAuctionSales(filter: CurrentAuctionFilter?) async throws -> [AuctionSalesItem] {
    []
  }
}

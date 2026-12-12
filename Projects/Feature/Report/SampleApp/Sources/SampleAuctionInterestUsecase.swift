//
//  SampleAuctionInterestUsecase.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 샘플앱용 찜한 물건. 한 쪽에 5개씩 3쪽 (12개)
final class SampleAuctionInterestUsecase: AuctionInterestUsecasable, @unchecked Sendable {
  static let shared = SampleAuctionInterestUsecase()

  private var page = 0
  private let pageSize = 5

  /// 실행 인자 `-interestEmpty YES` 면 찜한 물건이 없다.
  private var items: [InterestItem] {
    guard !UserDefaults.standard.bool(forKey: "interestEmpty") else { return [] }
    return SampleCrewCreateFixture.interests.map(SampleCrewCreateFixture.interestItem)
  }

  func isAuctionInterested(auctionID: Int) async throws -> Bool {
    items.contains { $0.id == auctionID }
  }

  func addInterest(auctionID: Int) async throws {}

  func removeInterest(auctionID: Int) async throws {}

  func resetPagination() async {
    page = 0
  }

  func loadInterest() async throws -> [InterestItem] {
    page = 0
    return slice(0)
  }

  func loadNextInterest() async throws -> [InterestItem] {
    page += 1
    return slice(page)
  }

  func loadInterestList(ids: [Int]) async throws -> [InterestWhether] {
    []
  }

  // MARK: - private method

  private func slice(_ page: Int) -> [InterestItem] {
    let start = page * pageSize
    guard start < items.count else { return [] }
    return Array(items[start..<min(start + pageSize, items.count)])
  }
}

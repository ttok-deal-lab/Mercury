//
//  AuctionDetailViewFactory.swift
//  Auction
//
//  Created by 송하민 on 12/29/24.
//

import Foundation
import SwiftUI
import Combine

import Router
import Domain

/// CrewSection: 매물 상세 아래 임장크루 섹션 (A11). 앱이 임장크루 모듈 구현을 주입한다.
public struct AuctionDetailViewFactory<MapView: MapViewable, CrewSection: AuctionRelatedCrewSectionViewable>: ViewFactory {
  
  private let auctionDetailUsecase: AuctionDetailUsecase
  private let auctionInterestUsecase: any AuctionInterestUsecasable
  
  public init(
    auctionDetailUsecase: AuctionDetailUsecase,
    auctionInterestUsecase: any AuctionInterestUsecasable
  ) {
    self.auctionDetailUsecase = auctionDetailUsecase
    self.auctionInterestUsecase = auctionInterestUsecase
  }
  
  public func makeView(
    _ auctionRoute: AuctionDetailRoute
  ) -> some View {
    switch auctionRoute.route {
    case .auctionDetail(let auctionID):
      AuctionDetailView<MapView, CrewSection>(
        auctionID: auctionID,
        auctionDetailUsecase: self.auctionDetailUsecase,
        auctionInterestUsecase: self.auctionInterestUsecase
      )
    }
  }
}

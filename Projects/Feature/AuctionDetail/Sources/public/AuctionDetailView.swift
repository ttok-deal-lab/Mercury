//
//  AuctionDetailView.swift
//  Auction
//
//  Created by 송하민 on 11/1/25.
//

import SwiftUI
import Combine

import AppFoundation
import UIComponent
import Domain
import Router

/// CrewSection: 아래 임장크루 섹션 (앱에서는 임장크루 모듈 구현을 주입)
public struct AuctionDetailView<MapView: MapViewable, CrewSection: AuctionRelatedCrewSectionViewable>: View {
  @State private var modelData: AuctionDetailModelData
  
  public init(
    auctionID: Int,
    auctionDetailUsecase: AuctionDetailUsecase,
    auctionInterestUsecase: any AuctionInterestUsecasable
  ) {
    self.modelData = AuctionDetailModelData(
      auctionDetailUsecase: auctionDetailUsecase,
      auctionInterestUsecase: auctionInterestUsecase,
      auctionID: auctionID
    )
  }
  
  public var body: some View {
    AuctionDetailMainContentView<MapView, CrewSection>(modelData: $modelData)
  }
}

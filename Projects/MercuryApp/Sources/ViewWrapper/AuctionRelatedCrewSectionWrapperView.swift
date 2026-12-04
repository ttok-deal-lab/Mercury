//
//  AuctionRelatedCrewSectionWrapperView.swift
//  MercuryApp
//
//  Created by 최수훈 on 12/5/26.
//

import SwiftUI

import Domain
import Infrastructure
import Report
import Router

/// 매물 상세(A11)에 넣는 임장크루 섹션. 매물 상세 모듈은 이 래퍼를 제네릭으로만 안다.
public struct AuctionRelatedCrewSectionWrapperView: View, AuctionRelatedCrewSectionViewable {

  private let hostView: AuctionRelatedCrewSectionView

  public init(salesID: Int) {
    self.hostView = AuctionRelatedCrewSectionView(
      salesID: salesID,
      crewScheduleUsecase: CrewScheduleUsecase(repository: CrewScheduleRepository()),
      crewReportUsecase: CrewReportUsecase(repository: CrewReportRepository())
    )
  }

  public var body: some View {
    hostView
  }
}

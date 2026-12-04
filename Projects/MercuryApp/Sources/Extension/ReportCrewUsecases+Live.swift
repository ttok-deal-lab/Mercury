//
//  ReportCrewUsecases+Live.swift
//  MercuryApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain
import Infrastructure
import Report

extension ReportCrewUsecases {
  /// 앱에서 쓰는 실제 유스케이스 묶음 (탭 화면과 화면 팩토리가 함께 쓴다)
  static func live() -> ReportCrewUsecases {
    ReportCrewUsecases(
      match: CrewMatchUsecase(repository: CrewMatchRepository()),
      order: CrewOrderUsecase(repository: CrewOrderRepository()),
      point: CrewPointUsecase(repository: CrewPointRepository()),
      notice: CrewNoticeUsecase(repository: CrewNoticeRepository()),
      comment: CrewCommentUsecase(repository: CrewCommentRepository()),
      community: CrewCommunityUsecase(repository: CrewCommunityRepository()),
      review: CrewReviewUsecase(repository: CrewReviewRepository()),
      report: CrewReportUsecase(repository: CrewReportRepository()),
      introTemplate: CrewIntroTemplateUsecase(repository: CrewIntroTemplateRepository()),
      settlement: CrewSettlementUsecase(repository: CrewSettlementRepository()),
      operation: CrewOperationUsecase(repository: CrewOperationRepository()),
      notification: UserNotificationUsecase(repository: UserNotificationRepository()),
      interest: AuctionInterestUsecase(repository: AuctionInterestRepository()),
      auctionList: AuctionSalesListUsecase(repository: AuctionSalesListRepository())
    )
  }
}

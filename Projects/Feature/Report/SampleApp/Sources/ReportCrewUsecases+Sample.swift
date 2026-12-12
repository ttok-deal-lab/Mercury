//
//  ReportCrewUsecases+Sample.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Report

extension ReportCrewUsecases {
  /// 샘플앱의 유스케이스 묶음 (서버 없이 메모리 데이터)
  static let sample = ReportCrewUsecases(
    match: SampleCrewMatchUsecase.shared,
    order: SampleCrewOrderUsecase.shared,
    point: SampleCrewPointUsecase.shared,
    notice: SampleCrewNoticeUsecase.shared,
    comment: SampleCrewCommentUsecase.shared,
    community: SampleCrewCommunityUsecase.shared,
    review: SampleCrewReviewUsecase.shared,
    report: SampleCrewReportUsecase.shared,
    introTemplate: SampleCrewIntroTemplateUsecase.shared,
    settlement: SampleCrewSettlementUsecase.shared,
    operation: SampleCrewOperationUsecase.shared,
    notification: SampleUserNotificationUsecase.shared,
    interest: SampleAuctionInterestUsecase.shared,
    auctionList: SampleAuctionListUsecase.shared
  )
}

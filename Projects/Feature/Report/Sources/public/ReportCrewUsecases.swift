//
//  ReportCrewUsecases.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 임장크루 화면들이 쓰는 유스케이스 묶음. 화면이 늘어도 팩토리 생성자가 길어지지 않게 한곳에 모은다.
public struct ReportCrewUsecases {
  public let match: CrewMatchUsecasable
  public let order: CrewOrderUsecasable
  public let point: CrewPointUsecasable
  public let notice: CrewNoticeUsecasable
  public let comment: CrewCommentUsecasable
  public let community: CrewCommunityUsecasable
  public let review: CrewReviewUsecasable
  public let report: CrewReportUsecasable
  public let introTemplate: CrewIntroTemplateUsecasable
  public let settlement: CrewSettlementUsecasable
  public let operation: CrewOperationUsecasable
  public let notification: UserNotificationUsecasable
  /// 크루 만들기의 찜한 물건 불러오기 (E2)
  public let interest: AuctionInterestUsecasable
  /// 크루 만들기의 물건 검색 (E2-1)
  public let auctionList: AuctionSalesListUsecasable

  public init(
    match: CrewMatchUsecasable,
    order: CrewOrderUsecasable,
    point: CrewPointUsecasable,
    notice: CrewNoticeUsecasable,
    comment: CrewCommentUsecasable,
    community: CrewCommunityUsecasable,
    review: CrewReviewUsecasable,
    report: CrewReportUsecasable,
    introTemplate: CrewIntroTemplateUsecasable,
    settlement: CrewSettlementUsecasable,
    operation: CrewOperationUsecasable,
    notification: UserNotificationUsecasable,
    interest: AuctionInterestUsecasable,
    auctionList: AuctionSalesListUsecasable
  ) {
    self.match = match
    self.order = order
    self.point = point
    self.notice = notice
    self.comment = comment
    self.community = community
    self.review = review
    self.report = report
    self.introTemplate = introTemplate
    self.settlement = settlement
    self.operation = operation
    self.notification = notification
    self.interest = interest
    self.auctionList = auctionList
  }
}

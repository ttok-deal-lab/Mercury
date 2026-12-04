//
//  CrewLeaderApplyRequest.swift
//  Domain
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

/// 크루장 신청 (API 5판). 필수: 크루장 이름, 활동 지역, SNS 링크, 연락처
public struct CrewLeaderApplyRequest: Sendable {
  public let leaderName: String
  /// 활동 지역. 서버에는 쉼표로 이어 보낸다. 예) 서울 관악구, 서울 동작구
  public let activityRegions: [String]
  /// 1~10개. 이름은 크루장 프로필의 버튼 이름이 된다.
  public let snsLinks: [CrewSnsLink]
  /// 프로필에 공개되지 않는다.
  public let contact: String
  /// 1,000자까지. 승인되면 대표 소개 템플릿이 된다.
  public let introduction: String?
  public let investmentYears: Int?
  public let certifications: String?
  /// PDF, 5MB 이하
  public let portfolioFile: CrewAttachmentFile?
  /// JPEG, PNG, WEBP, 5MB 이하
  public let profileImageFile: CrewAttachmentFile?

  public init(
    leaderName: String,
    activityRegions: [String],
    snsLinks: [CrewSnsLink],
    contact: String,
    introduction: String?,
    investmentYears: Int?,
    certifications: String?,
    portfolioFile: CrewAttachmentFile?,
    profileImageFile: CrewAttachmentFile?
  ) {
    self.leaderName = leaderName
    self.activityRegions = activityRegions
    self.snsLinks = snsLinks
    self.contact = contact
    self.introduction = introduction
    self.investmentYears = investmentYears
    self.certifications = certifications
    self.portfolioFile = portfolioFile
    self.profileImageFile = profileImageFile
  }
}

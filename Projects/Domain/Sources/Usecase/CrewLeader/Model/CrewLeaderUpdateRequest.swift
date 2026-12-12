//
//  CrewLeaderUpdateRequest.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루장 프로필 수정 (D7). 소개는 소개 템플릿에서 고쳐서 여기 없다.
public struct CrewLeaderUpdateRequest: Sendable {
  public let leaderName: String
  public let activityRegions: [String]
  /// 전체 목록으로 바꾼다 (1~10개).
  public let snsLinks: [CrewSnsLink]
  public let contact: String
  public let investmentYears: Int?
  public let certifications: String?
  /// 보내면 바꾼다. PDF, 5MB 이하
  public let portfolioFile: CrewAttachmentFile?
  /// 보내면 바꾼다. JPEG, PNG, WEBP, 5MB 이하
  public let profileImageFile: CrewAttachmentFile?

  public init(
    leaderName: String,
    activityRegions: [String],
    snsLinks: [CrewSnsLink],
    contact: String,
    investmentYears: Int?,
    certifications: String?,
    portfolioFile: CrewAttachmentFile?,
    profileImageFile: CrewAttachmentFile?
  ) {
    self.leaderName = leaderName
    self.activityRegions = activityRegions
    self.snsLinks = snsLinks
    self.contact = contact
    self.investmentYears = investmentYears
    self.certifications = certifications
    self.portfolioFile = portfolioFile
    self.profileImageFile = profileImageFile
  }
}

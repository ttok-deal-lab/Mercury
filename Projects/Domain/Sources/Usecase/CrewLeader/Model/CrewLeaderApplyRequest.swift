//
//  CrewLeaderApplyRequest.swift
//  Domain
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

/// 크루장 신청 입력. 활동명(leaderName) 은 로그인 사용자 이름으로 Repository 가 채운다.
public struct CrewLeaderApplyRequest: Sendable {
  public let introduction: String?
  public let snsLinks: [String]
  public let contact: String?
  public let investmentYears: Int?
  public let portfolioFile: CrewAttachmentFile?
  
  public init(
    introduction: String?,
    snsLinks: [String],
    contact: String?,
    investmentYears: Int?,
    portfolioFile: CrewAttachmentFile?
  ) {
    self.introduction = introduction
    self.snsLinks = snsLinks
    self.contact = contact
    self.investmentYears = investmentYears
    self.portfolioFile = portfolioFile
  }
}

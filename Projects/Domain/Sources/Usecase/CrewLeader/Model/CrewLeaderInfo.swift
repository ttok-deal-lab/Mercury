//
//  CrewLeaderInfo.swift
//  Domain
//
//  Created by 최수훈 on 10/10/26.
//

import Foundation

/// 현재 로그인한 사용자의 임장크루장 정보.
public struct CrewLeaderInfo: Sendable {
  public let userId: Int
  public let name: String?
  public let introduction: String?
  public let status: CrewLeaderStatusType?
  public let statusReason: String?
  public let averageRating: Double?
  public let reviewCount: Int?
  public let snsLinks: [String]
  public let activityRegion: String?
  public let certifications: String?
  public let contact: String?
  public let investmentAssets: Int?
  public let investmentYears: Int?
  /// SNS 링크 (버튼 이름과 주소). snsLinks 는 이 중 주소만 모은 값이다.
  public let links: [CrewSnsLink]
  /// 프로필 이미지 서명 URL (1시간)
  public let profileImageURL: URL?
  /// 진행 크루 수 (모집 중, 성사, 완료). 공개 프로필에서 온다.
  public let crewCount: Int?
  /// 올린 포트폴리오 파일 이름과 서명 URL. 본인 응답에만 온다.
  public let portfolioFileName: String?
  public let portfolioURL: URL?
  /// 신청(처음 등록)한 시각
  public let appliedAt: Date?
  
  /// 승인된 크루장인지
  public var isActive: Bool {
    status == .active
  }
  
  public init(
    userId: Int,
    name: String?,
    introduction: String?,
    status: CrewLeaderStatusType?,
    statusReason: String?,
    averageRating: Double?,
    reviewCount: Int?,
    snsLinks: [String],
    activityRegion: String?,
    certifications: String?,
    contact: String?,
    investmentAssets: Int?,
    investmentYears: Int?,
    links: [CrewSnsLink] = [],
    profileImageURL: URL? = nil,
    crewCount: Int? = nil,
    portfolioFileName: String? = nil,
    portfolioURL: URL? = nil,
    appliedAt: Date? = nil
  ) {
    self.userId = userId
    self.name = name
    self.introduction = introduction
    self.status = status
    self.statusReason = statusReason
    self.averageRating = averageRating
    self.reviewCount = reviewCount
    self.snsLinks = snsLinks
    self.activityRegion = activityRegion
    self.certifications = certifications
    self.contact = contact
    self.investmentAssets = investmentAssets
    self.investmentYears = investmentYears
    self.links = links
    self.profileImageURL = profileImageURL
    self.crewCount = crewCount
    self.portfolioFileName = portfolioFileName
    self.portfolioURL = portfolioURL
    self.appliedAt = appliedAt
  }
}

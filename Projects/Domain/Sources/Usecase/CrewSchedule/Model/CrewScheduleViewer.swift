//
//  CrewScheduleViewer.swift
//  Domain
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

/// 크루 상세를 보는 사람의 상태. 하단 버튼과 공개 범위를 가른다.
public struct CrewScheduleViewer: Sendable, Equatable {
  public let role: CrewViewerRoleType
  /// 이 크루의 가장 최근 신청
  public let match: CrewViewerMatch?
  /// 오픈 알림 신청 여부 (모집예정 크루)
  public let isOpenAlarmed: Bool
  /// 내가 낸 크루원 보고서 (임장 완료 크루원)
  public let myReports: [CrewMyReport]
  public let isReviewWritten: Bool
  /// 가장 최근 참가로 쓴 리뷰 ID
  public let reviewId: Int?
  /// 크루장이 나를 차단. true 면 참가 신청, 댓글 작성이 막힌다.
  public let isBlockedByLeader: Bool
  
  public init(
    role: CrewViewerRoleType,
    match: CrewViewerMatch?,
    isOpenAlarmed: Bool,
    myReports: [CrewMyReport],
    isReviewWritten: Bool,
    reviewId: Int?,
    isBlockedByLeader: Bool
  ) {
    self.role = role
    self.match = match
    self.isOpenAlarmed = isOpenAlarmed
    self.myReports = myReports
    self.isReviewWritten = isReviewWritten
    self.reviewId = reviewId
    self.isBlockedByLeader = isBlockedByLeader
  }
}

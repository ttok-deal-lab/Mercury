//
//  CrewPreviousLeaderIntro.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 이전 크루에 저장된 크루장 소개 (크루를 만들 때 남긴 글)
public struct CrewPreviousLeaderIntro: Sendable, Identifiable, Equatable {
  public let crewScheduleId: Int
  /// 크루 제목
  public let title: String
  /// 임장일
  public let scheduleDate: Date?
  public let status: CrewScheduleStatusType?
  public let leaderIntro: String

  public var id: Int { crewScheduleId }

  public init(crewScheduleId: Int, title: String, scheduleDate: Date?, status: CrewScheduleStatusType?, leaderIntro: String) {
    self.crewScheduleId = crewScheduleId
    self.title = title
    self.scheduleDate = scheduleDate
    self.status = status
    self.leaderIntro = leaderIntro
  }
}

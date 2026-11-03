//
//  CrewMatch.swift
//  Domain
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

/// 크루 참가 신청
public struct CrewMatch: Sendable {
  public let id: Int
  public let crewScheduleId: Int
  public let crewLeaderUserId: Int
  public let participantCount: Int
  public let status: CrewMatchStatusType?
  
  public init(id: Int, crewScheduleId: Int, crewLeaderUserId: Int, participantCount: Int, status: CrewMatchStatusType?) {
    self.id = id
    self.crewScheduleId = crewScheduleId
    self.crewLeaderUserId = crewLeaderUserId
    self.participantCount = participantCount
    self.status = status
  }
}

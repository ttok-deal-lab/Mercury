//
//  CrewScheduleCommentDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewScheduleCommentDTO: Decodable {
  let commentId: Int?
  let crewScheduleId: Int?
  let userId: Int?
  let nickname: String?
  let userType: String?
  let content: String?
  let status: String?
  let parentCommentId: Int?
  let replies: [CrewScheduleCommentDTO]?
  let createdAt: String?
  let updatedAt: String?

  func toCrewComment() -> CrewComment? {
    guard let commentId else { return nil }
    return CrewComment(
      id: commentId,
      crewScheduleId: crewScheduleId ?? 0,
      userId: userId ?? 0,
      nickname: nickname ?? "",
      authorType: userType.flatMap(CrewCommentAuthorType.init(rawValue:)) ?? .generalUser,
      content: content ?? "",
      status: status.flatMap(CrewCommentStatusType.init(rawValue:)) ?? .active,
      parentCommentId: parentCommentId,
      replies: (replies ?? []).compactMap { $0.toCrewComment() },
      createdAt: CrewDateFormat.parseDateTime(createdAt),
      updatedAt: CrewDateFormat.parseDateTime(updatedAt)
    )
  }
}

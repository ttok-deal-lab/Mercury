//
//  CrewScheduleNoticeDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

import Domain

struct CrewScheduleNoticeDTO: Decodable {
  let noticeId: Int?
  let crewScheduleId: Int?
  let authorType: String?
  let authorName: String?
  let content: String?
  let createdAt: String?
  let updatedAt: String?
  
  func toCrewScheduleNotice() -> CrewScheduleNotice? {
    guard let noticeId else { return nil }
    return CrewScheduleNotice(
      id: noticeId,
      crewScheduleId: crewScheduleId ?? 0,
      authorType: authorType.flatMap(CrewNoticeAuthorType.init(rawValue:)) ?? .leader,
      authorName: authorName?.nilIfEmpty,
      content: content ?? "",
      createdAt: CrewDateFormat.parseDateTime(createdAt),
      updatedAt: CrewDateFormat.parseDateTime(updatedAt)
    )
  }
}

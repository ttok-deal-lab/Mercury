//
//  CrewLeaderIntroTemplateDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewLeaderIntroTemplateDTO: Decodable {
  let templateId: Int?
  let name: String?
  let content: String?
  let renderedContent: String?
  let representative: Bool?
  let usedCrewCount: Int?
  let createdAt: String?
  let updatedAt: String?

  func toCrewIntroTemplate() -> CrewIntroTemplate? {
    guard let templateId else { return nil }
    let content = content ?? ""
    return CrewIntroTemplate(
      id: templateId,
      name: name ?? "",
      content: content,
      renderedContent: renderedContent ?? content,
      isRepresentative: representative ?? false,
      usedCrewCount: usedCrewCount ?? 0,
      createdAt: CrewDateFormat.parseDateTime(createdAt),
      updatedAt: CrewDateFormat.parseDateTime(updatedAt)
    )
  }
}

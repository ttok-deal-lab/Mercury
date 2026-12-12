//
//  CrewLeaderIntroTemplatesDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewLeaderIntroTemplatesDTO: Decodable {
  let templates: [CrewLeaderIntroTemplateDTO]?
  let maxCount: Int?
  let autoFillItems: [CrewLeaderIntroAutoFillItemDTO]?

  func toCrewIntroTemplateList() -> CrewIntroTemplateList {
    CrewIntroTemplateList(
      templates: (templates ?? []).compactMap { $0.toCrewIntroTemplate() },
      // 스펙의 기본 상한
      maxCount: maxCount ?? 5,
      autoFillItems: (autoFillItems ?? []).compactMap { $0.toCrewIntroAutoFillItem() }
    )
  }
}

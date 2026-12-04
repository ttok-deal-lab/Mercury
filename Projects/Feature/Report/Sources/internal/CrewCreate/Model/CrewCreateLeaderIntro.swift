//
//  CrewCreateLeaderIntro.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 크루장 소개로 불러온 글. 템플릿이면 템플릿 id 만 보내 서버가 그 템플릿의 지금 글로 저장하고,
/// 이전 크루에서 불러왔으면 글을 그대로 보낸다.
struct CrewCreateLeaderIntro: Equatable {
  /// 카드 제목 (템플릿 이름 또는 이전 크루 제목)
  let title: String
  let content: String
  /// 템플릿에서 불러왔을 때만
  let templateId: Int?
  let isRepresentative: Bool

  static func template(_ template: CrewIntroTemplate) -> CrewCreateLeaderIntro {
    CrewCreateLeaderIntro(
      title: template.name,
      content: template.renderedContent,
      templateId: template.id,
      isRepresentative: template.isRepresentative
    )
  }

  static func previous(_ intro: CrewPreviousLeaderIntro) -> CrewCreateLeaderIntro {
    CrewCreateLeaderIntro(title: intro.title, content: intro.leaderIntro, templateId: nil, isRepresentative: false)
  }
}

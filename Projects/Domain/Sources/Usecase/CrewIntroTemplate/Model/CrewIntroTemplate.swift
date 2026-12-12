//
//  CrewIntroTemplate.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루장 소개 템플릿. 대표 템플릿이 크루장 프로필의 소개가 된다.
public struct CrewIntroTemplate: Sendable, Identifiable, Equatable {
  public let id: Int
  /// 이름 (20자까지)
  public let name: String
  /// 저장된 본문. 자동 입력 항목({활동 지역} 등)이 그대로 들어 있다 (편집용).
  public let content: String
  /// 자동 입력 항목을 지금 값으로 바꾼 글 (미리보기, 불러오기용)
  public let renderedContent: String
  /// 대표 템플릿. 하나뿐이고 지울 수 없다.
  public let isRepresentative: Bool
  /// 이 템플릿으로 만든 크루 수
  public let usedCrewCount: Int
  public let createdAt: Date?
  /// 이름이나 본문을 고친 시각
  public let updatedAt: Date?

  public init(
    id: Int,
    name: String,
    content: String,
    renderedContent: String,
    isRepresentative: Bool,
    usedCrewCount: Int,
    createdAt: Date?,
    updatedAt: Date?
  ) {
    self.id = id
    self.name = name
    self.content = content
    self.renderedContent = renderedContent
    self.isRepresentative = isRepresentative
    self.usedCrewCount = usedCrewCount
    self.createdAt = createdAt
    self.updatedAt = updatedAt
  }
}

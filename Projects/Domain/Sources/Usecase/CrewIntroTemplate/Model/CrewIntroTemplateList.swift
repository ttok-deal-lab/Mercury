//
//  CrewIntroTemplateList.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 내 소개 템플릿 목록
public struct CrewIntroTemplateList: Sendable, Equatable {
  /// 대표 먼저, 그다음 최근 수정순
  public let templates: [CrewIntroTemplate]
  /// 저장할 수 있는 최대 개수
  public let maxCount: Int
  /// 자동 입력 항목 (칩 순서)
  public let autoFillItems: [CrewIntroAutoFillItem]

  public var canAddMore: Bool {
    templates.count < maxCount
  }

  public init(templates: [CrewIntroTemplate], maxCount: Int, autoFillItems: [CrewIntroAutoFillItem]) {
    self.templates = templates
    self.maxCount = maxCount
    self.autoFillItems = autoFillItems
  }
}

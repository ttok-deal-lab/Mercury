//
//  CrewIntroTemplateUsecasable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 크루장 소개 템플릿. 활동 중 크루장이 아니면 404 로 실패한다.
public protocol CrewIntroTemplateUsecasable {
  func fetchTemplates() async throws -> CrewIntroTemplateList
  /// 만들기. 이름 1~20자, 본문 1~1,000자. 이미 최대 개수면 introTemplateLimitExceeded
  func createTemplate(name: String, content: String, isRepresentative: Bool) async throws -> CrewIntroTemplate
  /// 수정. 대표 템플릿을 대표에서 빼면 introTemplateRepresentativeRequired
  func updateTemplate(id: Int, name: String, content: String, isRepresentative: Bool) async throws -> CrewIntroTemplate
  /// 삭제. 대표 템플릿은 introTemplateRepresentativeRequired 로 실패한다.
  func deleteTemplate(id: Int) async throws
  /// 복제. 이미 최대 개수면 introTemplateLimitExceeded
  func copyTemplate(id: Int) async throws -> CrewIntroTemplate
  func setRepresentative(id: Int) async throws -> CrewIntroTemplate
  /// 이전 크루에 남긴 크루장 소개 (최근 크루부터)
  func fetchPreviousIntros(cursor: Int?) async throws -> CrewCursorPage<CrewPreviousLeaderIntro>
}

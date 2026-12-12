//
//  CrewIntroTemplateRepositoriable.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public protocol CrewIntroTemplateRepositoriable {
  func fetchTemplates() async throws -> CrewIntroTemplateList
  func createTemplate(name: String, content: String, isRepresentative: Bool) async throws -> CrewIntroTemplate
  func updateTemplate(id: Int, name: String, content: String, isRepresentative: Bool) async throws -> CrewIntroTemplate
  func deleteTemplate(id: Int) async throws
  func copyTemplate(id: Int) async throws -> CrewIntroTemplate
  func setRepresentative(id: Int) async throws -> CrewIntroTemplate
  func fetchPreviousIntros(cursor: Int?, size: Int) async throws -> CrewCursorPage<CrewPreviousLeaderIntro>
}

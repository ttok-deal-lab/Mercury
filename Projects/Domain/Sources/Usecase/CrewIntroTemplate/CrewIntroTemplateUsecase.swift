//
//  CrewIntroTemplateUsecase.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation

public final class CrewIntroTemplateUsecase: CrewIntroTemplateUsecasable {

  /// 스펙 기본값과 같은 페이지 크기
  private let pageSize = 20
  private let nameLength = 1...20
  private let contentLength = 1...1_000
  private let repository: CrewIntroTemplateRepositoriable

  public init(repository: CrewIntroTemplateRepositoriable) {
    self.repository = repository
  }

  public func fetchTemplates() async throws -> CrewIntroTemplateList {
    try await repository.fetchTemplates()
  }

  public func createTemplate(name: String, content: String, isRepresentative: Bool) async throws -> CrewIntroTemplate {
    let (name, content) = try validated(name: name, content: content)
    return try await repository.createTemplate(name: name, content: content, isRepresentative: isRepresentative)
  }

  public func updateTemplate(id: Int, name: String, content: String, isRepresentative: Bool) async throws -> CrewIntroTemplate {
    let (name, content) = try validated(name: name, content: content)
    return try await repository.updateTemplate(id: id, name: name, content: content, isRepresentative: isRepresentative)
  }

  public func deleteTemplate(id: Int) async throws {
    try await repository.deleteTemplate(id: id)
  }

  public func copyTemplate(id: Int) async throws -> CrewIntroTemplate {
    try await repository.copyTemplate(id: id)
  }

  public func setRepresentative(id: Int) async throws -> CrewIntroTemplate {
    try await repository.setRepresentative(id: id)
  }

  public func fetchPreviousIntros(cursor: Int?) async throws -> CrewCursorPage<CrewPreviousLeaderIntro> {
    try await repository.fetchPreviousIntros(cursor: cursor, size: pageSize)
  }

  private func validated(name: String, content: String) throws -> (name: String, content: String) {
    let name = name.trimmingCharacters(in: .whitespacesAndNewlines)
    let content = content.trimmingCharacters(in: .whitespacesAndNewlines)
    guard nameLength.contains(name.count), contentLength.contains(content.count) else {
      throw MercuryError(.crewInvalidRequest)
    }
    return (name, content)
  }
}

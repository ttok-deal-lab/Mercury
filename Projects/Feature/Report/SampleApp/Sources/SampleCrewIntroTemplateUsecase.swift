//
//  SampleCrewIntroTemplateUsecase.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 샘플앱용 CrewIntroTemplateUsecasable. 화면을 만드는 story 에서 필요한 응답을 채운다.
final class SampleCrewIntroTemplateUsecase: CrewIntroTemplateUsecasable, @unchecked Sendable {
  static let shared = SampleCrewIntroTemplateUsecase()

  func fetchTemplates() async throws -> CrewIntroTemplateList {
    throw SampleUnavailableError(function: "fetchTemplates")
  }

  func createTemplate(name: String, content: String, isRepresentative: Bool) async throws -> CrewIntroTemplate {
    throw SampleUnavailableError(function: "createTemplate")
  }

  func updateTemplate(id: Int, name: String, content: String, isRepresentative: Bool) async throws -> CrewIntroTemplate {
    throw SampleUnavailableError(function: "updateTemplate")
  }

  func deleteTemplate(id: Int) async throws {
    throw SampleUnavailableError(function: "deleteTemplate")
  }

  func copyTemplate(id: Int) async throws -> CrewIntroTemplate {
    throw SampleUnavailableError(function: "copyTemplate")
  }

  func setRepresentative(id: Int) async throws -> CrewIntroTemplate {
    throw SampleUnavailableError(function: "setRepresentative")
  }

  func fetchPreviousIntros(cursor: Int?) async throws -> CrewCursorPage<CrewPreviousLeaderIntro> {
    throw SampleUnavailableError(function: "fetchPreviousIntros")
  }
}

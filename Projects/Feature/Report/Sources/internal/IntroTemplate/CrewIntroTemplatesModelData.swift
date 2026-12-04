//
//  CrewIntroTemplatesModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

/// 소개 템플릿 관리 (D5)
@Observable
final class CrewIntroTemplatesModelData {
  var list: CrewIntroTemplateList?
  var isLoading = false
  var error: Error?

  var templates: [CrewIntroTemplate] {
    list?.templates ?? []
  }

  var canAddMore: Bool {
    list?.canAddMore ?? false
  }

  private let introTemplateUsecase: CrewIntroTemplateUsecasable

  init(introTemplateUsecase: CrewIntroTemplateUsecasable) {
    self.introTemplateUsecase = introTemplateUsecase
  }

  /// 편집하고 돌아오면 순서와 내용이 바뀌어 있어 들어올 때마다 다시 받는다.
  func onAppear() async {
    isLoading = list == nil
    defer { isLoading = false }
    do {
      list = try await introTemplateUsecase.fetchTemplates()
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  func setRepresentative(_ template: CrewIntroTemplate) async {
    await perform { _ = try await self.introTemplateUsecase.setRepresentative(id: template.id) }
  }

  func copy(_ template: CrewIntroTemplate) async {
    await perform { _ = try await self.introTemplateUsecase.copyTemplate(id: template.id) }
  }

  func delete(_ template: CrewIntroTemplate) async {
    await perform { try await self.introTemplateUsecase.deleteTemplate(id: template.id) }
  }

  /// 예) 10.12(월) 수정   크루 6개에 사용
  func footer(_ template: CrewIntroTemplate) -> String {
    var parts: [String] = []
    if let updatedAt = template.updatedAt {
      parts.append(L10n.crewTemplateUpdated(CrewFormat.shortDate(updatedAt)))
    }
    if template.usedCrewCount > 0 {
      parts.append(L10n.crewTemplateUsed(template.usedCrewCount))
    }
    return parts.joined(separator: "   ")
  }

  // MARK: - private method

  private func perform(_ action: @escaping () async throws -> Void) async {
    isLoading = true
    defer { isLoading = false }
    do {
      try await action()
      list = try await introTemplateUsecase.fetchTemplates()
    } catch let error as CrewServerError {
      switch error.code {
      case .introTemplateLimitExceeded:
        MercuryToast.shared.present(title: L10n.crewTemplateLimit(list?.maxCount ?? 5), toastType: .urgent)
      case .introTemplateRepresentativeRequired:
        MercuryToast.shared.present(title: L10n.crewTemplateRepresentativeRequired, toastType: .urgent)
      default:
        self.error = error.toMercuryError() ?? MercuryError(.unknown)
      }
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }
}

//
//  CrewIntroTemplateEditModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain
import UIComponent

/// 소개 템플릿 만들기, 편집 (D6)
// 비동기 메서드가 메인 스레드 밖에서 상태를 바꾸면 화면 갱신이 빠질 수 있어 메인 액터에 묶는다.
@MainActor
@Observable
final class CrewIntroTemplateEditModelData {
  let templateID: Int?
  var name = ""
  var content = ""
  var isRepresentative = false
  /// 지금 대표인 템플릿을 편집 중이면 대표를 끌 수 없다 (대표는 꼭 하나).
  var isRepresentativeLocked = false
  var autoFillItems: [CrewIntroAutoFillItem] = []
  var isLoading = false
  var error: Error?

  static let nameMaxLength = 20
  static let contentMaxLength = 1_000

  var isSavable: Bool {
    let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
    let trimmedContent = content.trimmingCharacters(in: .whitespacesAndNewlines)
    return (1...Self.nameMaxLength).contains(trimmedName.count)
      && (1...Self.contentMaxLength).contains(trimmedContent.count)
  }

  /// 자동 입력 항목을 지금 값으로 바꾼 글. 서버의 renderedContent 와 같은 규칙
  var preview: String {
    autoFillItems.reduce(content) { text, item in
      text.replacingOccurrences(of: item.token, with: item.value)
    }
  }

  private let introTemplateUsecase: CrewIntroTemplateUsecasable

  init(templateID: Int?, introTemplateUsecase: CrewIntroTemplateUsecasable) {
    self.templateID = templateID
    self.introTemplateUsecase = introTemplateUsecase
  }

  func onAppear() async {
    guard autoFillItems.isEmpty else { return }
    isLoading = true
    defer { isLoading = false }
    do {
      let list = try await introTemplateUsecase.fetchTemplates()
      autoFillItems = list.autoFillItems
      if let templateID, let template = list.templates.first(where: { $0.id == templateID }) {
        name = template.name
        content = template.content
        isRepresentative = template.isRepresentative
        isRepresentativeLocked = template.isRepresentative
      } else if list.templates.isEmpty {
        // 첫 템플릿은 서버가 대표로 만든다.
        isRepresentative = true
        isRepresentativeLocked = true
      }
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  /// 커서 위치를 알 수 없어(TextEditor) 글 끝에 넣는다.
  func insert(_ item: CrewIntroAutoFillItem) {
    guard content.count + item.token.count <= Self.contentMaxLength else { return }
    content += item.token
  }

  func save() async -> Bool {
    guard isSavable, !isLoading else { return false }
    isLoading = true
    defer { isLoading = false }
    do {
      if let templateID {
        _ = try await introTemplateUsecase.updateTemplate(id: templateID, name: name, content: content, isRepresentative: isRepresentative)
      } else {
        _ = try await introTemplateUsecase.createTemplate(name: name, content: content, isRepresentative: isRepresentative)
      }
      MercuryToast.shared.present(title: L10n.crewTemplateSaved, toastType: .common)
      return true
    } catch let error as CrewServerError where error.code == .introTemplateLimitExceeded {
      MercuryToast.shared.present(title: L10n.crewTemplateLimit(5), toastType: .urgent)
      return false
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
      return false
    }
  }
}

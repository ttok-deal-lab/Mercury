//
//  CrewIntroPickerModelData.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import Domain

/// 소개 불러오기 (E5). 소개 템플릿(대표가 먼저)과 소개를 쓴 내 이전 크루(최신순) 중 하나를 고른다.
// 비동기 메서드가 메인 스레드 밖에서 상태를 바꾸면 화면 갱신이 빠질 수 있어 메인 액터에 묶는다.
@MainActor
@Observable
final class CrewIntroPickerModelData {
  var tab: CrewIntroPickerTabType = .template
  private(set) var templates: [CrewIntroTemplate] = []
  private(set) var previousIntros: [CrewPreviousLeaderIntro] = []
  var selectedTemplateID: Int?
  var selectedPreviousID: Int?
  private(set) var hasLoaded = false
  var isLoading: Bool = false
  var error: Error?

  var selectedIntro: CrewCreateLeaderIntro? {
    switch tab {
    case .template:
      templates.first { $0.id == selectedTemplateID }.map(CrewCreateLeaderIntro.template)
    case .previous:
      previousIntros.first { $0.id == selectedPreviousID }.map(CrewCreateLeaderIntro.previous)
    }
  }

  // MARK: - private property
  private let introTemplateUsecase: CrewIntroTemplateUsecasable
  private var cursor: Int?
  private var hasNext = false
  private var isLoadingNext = false

  // MARK: - life cycle
  init(introTemplateUsecase: CrewIntroTemplateUsecasable, selected: CrewCreateLeaderIntro?) {
    self.introTemplateUsecase = introTemplateUsecase
    self.selectedTemplateID = selected?.templateId
  }

  // MARK: - internal method

  func onAppear() async {
    guard !hasLoaded else { return }
    isLoading = true
    defer {
      isLoading = false
      hasLoaded = true
    }
    do {
      async let templateList = introTemplateUsecase.fetchTemplates()
      async let previousPage = introTemplateUsecase.fetchPreviousIntros(cursor: nil)
      templates = try await templateList.templates.sorted { $0.isRepresentative && !$1.isRepresentative }
      let page = try await previousPage
      previousIntros = page.items
      cursor = page.cursor
      hasNext = page.hasNext
    } catch {
      self.error = error.toMercuryError() ?? MercuryError(.unknown)
    }
  }

  func loadNextIfNeeded(current: CrewPreviousLeaderIntro) async {
    guard hasNext, !isLoadingNext, current.id == previousIntros.last?.id else { return }
    isLoadingNext = true
    defer { isLoadingNext = false }
    do {
      let page = try await introTemplateUsecase.fetchPreviousIntros(cursor: cursor)
      let existing = Set(previousIntros.map(\.id))
      previousIntros.append(contentsOf: page.items.filter { !existing.contains($0.id) })
      cursor = page.cursor
      hasNext = page.hasNext
    } catch {
      hasNext = false
    }
  }
}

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

  private let maxCount = 5
  private let autoFillItems = [
    CrewIntroAutoFillItem(token: "{활동 지역}", label: "활동 지역", value: "서울 관악구, 동작구"),
    CrewIntroAutoFillItem(token: "{투자 경력}", label: "투자 경력", value: "7"),
    CrewIntroAutoFillItem(token: "{진행 크루 수}", label: "진행 크루 수", value: "8"),
    CrewIntroAutoFillItem(token: "{평점}", label: "평점", value: "4.8")
  ]
  /// 와이어프레임 D5 의 템플릿 3개
  private lazy var templates: [CrewIntroTemplate] = [
    make(1, "기본 소개", "{활동 지역}에서 {투자 경력}년째 실거주와 투자를 함께 하고 있는 봉천임장왕입니다. 지금까지 {진행 크루 수}번 크루를 진행했어요. 매달 2회 경매 물건을 같이 정리해요.", isRepresentative: true, used: 6, updatedDaysAgo: 7),
    make(2, "초보자 대상", "처음 임장 가시는 분도 편하게 오세요. 체크리스트를 미리 드리고 현장에서 같이 봐요.", isRepresentative: false, used: 2, updatedDaysAgo: 20),
    make(3, "재개발 전문", "신림, 흑석 재개발 구역 위주로 사업 단계와 권리 관계를 함께 정리해요.", isRepresentative: false, used: 0, updatedDaysAgo: 40)
  ]
  private var nextID = 10

  private func render(_ content: String) -> String {
    autoFillItems.reduce(content) { $0.replacingOccurrences(of: $1.token, with: $1.value) }
  }

  private func make(_ id: Int, _ name: String, _ content: String, isRepresentative: Bool, used: Int, updatedDaysAgo: Int) -> CrewIntroTemplate {
    CrewIntroTemplate(
      id: id, name: name, content: content, renderedContent: render(content),
      isRepresentative: isRepresentative, usedCrewCount: used,
      createdAt: SampleCrewFixture.day(-updatedDaysAgo - 30), updatedAt: SampleCrewFixture.day(-updatedDaysAgo, hour: 10)
    )
  }

  /// 대표 먼저, 그다음 최근 수정순 (서버 정렬)
  private func sorted() -> [CrewIntroTemplate] {
    templates.sorted {
      if $0.isRepresentative != $1.isRepresentative { return $0.isRepresentative }
      return ($0.updatedAt ?? .distantPast) > ($1.updatedAt ?? .distantPast)
    }
  }

  private func replacing(_ id: Int, _ transform: (CrewIntroTemplate) -> CrewIntroTemplate) {
    templates = templates.map { $0.id == id ? transform($0) : $0 }
  }

  private func makingRepresentative(_ id: Int) {
    templates = templates.map {
      make($0.id, $0.name, $0.content, isRepresentative: $0.id == id, used: $0.usedCrewCount, updatedDaysAgo: 0)
    }
  }

  func fetchTemplates() async throws -> CrewIntroTemplateList {
    CrewIntroTemplateList(templates: sorted(), maxCount: maxCount, autoFillItems: autoFillItems)
  }

  func createTemplate(name: String, content: String, isRepresentative: Bool) async throws -> CrewIntroTemplate {
    guard templates.count < maxCount else { throw CrewServerError(code: .introTemplateLimitExceeded, statusCode: 409) }
    nextID += 1
    let template = make(nextID, name, content, isRepresentative: false, used: 0, updatedDaysAgo: 0)
    templates.append(template)
    if isRepresentative || templates.count == 1 { makingRepresentative(template.id) }
    return template
  }

  func updateTemplate(id: Int, name: String, content: String, isRepresentative: Bool) async throws -> CrewIntroTemplate {
    replacing(id) { make(id, name, content, isRepresentative: $0.isRepresentative, used: $0.usedCrewCount, updatedDaysAgo: 0) }
    if isRepresentative { makingRepresentative(id) }
    return templates.first { $0.id == id }!
  }

  func deleteTemplate(id: Int) async throws {
    guard templates.first(where: { $0.id == id })?.isRepresentative != true else {
      throw CrewServerError(code: .introTemplateRepresentativeRequired, statusCode: 409)
    }
    templates.removeAll { $0.id == id }
  }

  func copyTemplate(id: Int) async throws -> CrewIntroTemplate {
    guard let original = templates.first(where: { $0.id == id }) else { throw URLError(.fileDoesNotExist) }
    return try await createTemplate(name: original.name, content: original.content, isRepresentative: false)
  }

  func setRepresentative(id: Int) async throws -> CrewIntroTemplate {
    makingRepresentative(id)
    return templates.first { $0.id == id }!
  }

  /// 소개를 쓴 내 이전 크루 (최신순)
  func fetchPreviousIntros(cursor: Int?) async throws -> CrewCursorPage<CrewPreviousLeaderIntro> {
    let items = [
      CrewPreviousLeaderIntro(
        crewScheduleId: 102,
        title: "봉천동 아파트 3곳 같이 임장해요",
        scheduleDate: SampleCrewFixture.day(3),
        status: .recruiting,
        leaderIntro: "관악구에서 7년째 실거주와 투자를 함께 하고 있어요. 이번에는 봉천동 대단지 위주로 봐요."
      ),
      CrewPreviousLeaderIntro(
        crewScheduleId: 9102,
        title: "상도 래미안 시세 비교",
        scheduleDate: SampleCrewFixture.day(-12),
        status: .completed,
        leaderIntro: "상도동 시세 흐름을 실거래가로 같이 정리해 드려요."
      )
    ]
    return CrewCursorPage(items: items, hasNext: false, cursor: nil, totalCount: items.count)
  }
}

//
//  SampleCatalogEntry.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

import Report
import Router

/// 카탈로그 한 줄. id 는 실행 인자 `-catalog <id>` 로 그 화면을 바로 열 때 쓴다 (maestro 스크린샷).
struct SampleCatalogEntry: Identifiable {
  let id: String
  let title: String
  let destination: SampleCatalogDestinationType
}

extension SampleCatalogEntry {
  static let sections: [(title: String, entries: [SampleCatalogEntry])] = [
    (
      "견본 (v10 규칙 보드 대조)",
      ReportDebugGalleryPageType.allCases.map {
        SampleCatalogEntry(id: "gallery.\($0.rawValue)", title: $0.title, destination: .root(.gallery($0)))
      }
    ),
    (
      "탐색",
      [
        SampleCatalogEntry(id: "tab", title: "A1 임장크루 탭", destination: .root(.reportTab)),
        SampleCatalogEntry(id: "search", title: "A7 크루 검색", destination: .route(.report(ReportRoute(route: .crewSearch))))
      ]
    ),
    (
      "상세 (B1, B1-2)",
      [
        detail("recruiting", "B1 모집중, 미참가", 102),
        detail("upcoming", "B1-2 모집예정 (오픈 알림)", 201),
        detail("seatFull", "B1-2 정원 마감", SampleCrewDetailFixture.seatFullID),
        detail("pendingPayment", "B1-2 결제 대기", SampleCrewDetailFixture.pendingPaymentID),
        detail("confirmed", "B1-2 참가 확정", SampleCrewDetailFixture.confirmedID),
        detail("recruitClosed", "B1-2 모집 마감 (미참가)", 301),
        detail("paymentExpired", "B1-2 결제 만료", SampleCrewDetailFixture.paymentExpiredID),
        detail("blocked", "B1-2 참가 불가 (크루장이 차단)", SampleCrewDetailFixture.blockedID),
        detail("noteOnly", "B1 물건 없이 글만 있는 크루", 107),
        detail("newLeader", "B1 무료, 신규 크루장", 105),
        detail("myCrew", "B1 크루장이 자기 크루를 볼 때", SampleCrewDetailFixture.myCrewID)
      ]
    ),
    (
      "크루장",
      [
        SampleCatalogEntry(id: "leader.apply", title: "D1 크루장 신청 안내", destination: .route(.report(ReportRoute(route: .crewLeaderApply)))),
        SampleCatalogEntry(id: "leader.applyForm", title: "D2 크루장 신청", destination: .route(.report(ReportRoute(route: .crewLeaderApplyDetail)))),
        SampleCatalogEntry(id: "leader.application", title: "D2-1 신청 내용 (심사 중)", destination: .route(.report(ReportRoute(route: .crewLeaderApplication)))),
        SampleCatalogEntry(id: "leader.center", title: "D4 크루장 센터", destination: .route(.report(ReportRoute(route: .crewLeaderCenter)))),
        SampleCatalogEntry(id: "leader.profileEdit", title: "D7 크루장 프로필 수정", destination: .route(.report(ReportRoute(route: .crewLeaderProfileEdit)))),
        SampleCatalogEntry(id: "leader.templates", title: "D5 소개 템플릿", destination: .route(.report(ReportRoute(route: .crewIntroTemplates)))),
        SampleCatalogEntry(id: "leader.templateNew", title: "D6 새 템플릿", destination: .route(.report(ReportRoute(route: .crewIntroTemplateEdit(templateID: nil))))),
        SampleCatalogEntry(id: "leader.settlements", title: "D8 정산 내역", destination: .route(.report(ReportRoute(route: .crewLeaderSettlements)))),
        SampleCatalogEntry(id: "crew.create", title: "E1 크루 만들기 (새 크루)", destination: .route(.report(ReportRoute(route: .crewCreate(scheduleID: nil))))),
        SampleCatalogEntry(id: "crew.createDraft", title: "E1 크루 만들기 (작성 중 이어서)", destination: .route(.report(ReportRoute(route: .crewCreate(scheduleID: 9101)))))
      ]
    ),
    (
      "계정, 알림 (D0-2, C8-2, C10)",
      [
        SampleCatalogEntry(id: "account.points", title: "D0-2 포인트 내역", destination: .route(.report(ReportRoute(route: .pointHistory)))),
        SampleCatalogEntry(id: "account.purchases", title: "C8-2 보고서 구매 내역", destination: .route(.report(ReportRoute(route: .reportPurchaseHistory)))),
        SampleCatalogEntry(id: "notifications", title: "C10 알림", destination: .route(.report(ReportRoute(route: .notificationList))))
      ]
    ),
    (
      "매물 상세 (A11)",
      [
        SampleCatalogEntry(id: "a11", title: "A11 이 물건 임장크루와 크루장 보고서", destination: .root(.propertyDetail(salesID: SamplePropertyCrewFixture.bothSalesID))),
        SampleCatalogEntry(id: "a11.reportOnly", title: "A11 크루장 보고서만", destination: .root(.propertyDetail(salesID: SamplePropertyCrewFixture.reportOnlySalesID))),
        SampleCatalogEntry(id: "a11.empty", title: "A11 둘 다 없음 (섹션 없음)", destination: .root(.propertyDetail(salesID: SamplePropertyCrewFixture.emptySalesID)))
      ]
    ),
    (
      "크루장 보고서 (E7)",
      [
        SampleCatalogEntry(id: "e7", title: "E7 크루장 보고서 등록 (실행 인자 -reportRegisterPreset YES 면 채워 연다)", destination: .route(.report(ReportRoute(route: .crewLeaderReportRegister(scheduleID: 102)))))
      ]
    )
  ]

  private static func detail(_ id: String, _ title: String, _ scheduleID: Int) -> SampleCatalogEntry {
    SampleCatalogEntry(
      id: "detail.\(id)",
      title: title,
      destination: .route(.report(ReportRoute(route: .crewDetail(scheduleID: scheduleID))))
    )
  }

  static func entry(id: String) -> SampleCatalogEntry? {
    sections.flatMap(\.entries).first { $0.id == id }
  }
}

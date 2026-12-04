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
        SampleCatalogEntry(id: "leader.center", title: "D4 크루장 센터", destination: .route(.report(ReportRoute(route: .crewLeaderCenter)))),
        SampleCatalogEntry(id: "crew.create", title: "크루 만들기 (구버전 1장 폼)", destination: .route(.report(ReportRoute(route: .createCrewRoom))))
      ]
    ),
    (
      "크루원 상세, 공지 (C3, C2-4, C3-1)",
      [
        memberDetail("success", "C3 성사, 크루원 (지도, 주소 복사)", SampleCrewMemberFixture.successID),
        memberDetail("successNoMap", "C3 성사, 좌표 없는 모임 장소", SampleCrewMemberFixture.successNoMapID),
        memberDetail("cancel.failed", "C2-4 미성사 (금액과 포인트 환불)", SampleCrewMemberFixture.failedID, isCancelRecord: true),
        memberDetail("cancel.leader", "C2-4 크루 취소 (크루장, 취소 글)", SampleCrewMemberFixture.leaderCancelledID, isCancelRecord: true),
        memberDetail("cancel.operator", "C2-4 크루 취소 (운영 사정, 포인트 환불)", SampleCrewMemberFixture.operatorCancelledID, isCancelRecord: true),
        memberDetail("cancel.me", "C2-4 내가 취소 (50% 환불)", SampleCrewMemberFixture.cancelledByMeID, isCancelRecord: true),
        memberDetail("cancel.apply", "C2-4 내가 취소 (결제 전 신청 취소)", SampleCrewMemberFixture.applyCancelledID, isCancelRecord: true),
        memberDetail("cancel.expired", "C2-4 결제 만료", SampleCrewMemberFixture.paymentExpiredID, isCancelRecord: true),
        notice("list", "C3-1 크루장 공지", SampleCrewMemberFixture.successID),
        notice("paging", "C3-1 공지 여러 페이지", SampleCrewMemberFixture.noticePagingID),
        notice("empty", "C3-1 공지 없음", SampleCrewMemberFixture.noticeEmptyID),
        notice("forbidden", "C3-1 볼 수 없는 크루 (403)", SampleCrewMemberFixture.noticeForbiddenID)
      ]
    )
  ]

  private static func memberDetail(_ id: String, _ title: String, _ scheduleID: Int, isCancelRecord: Bool = false) -> SampleCatalogEntry {
    SampleCatalogEntry(
      id: "member.\(id)",
      title: title,
      destination: .route(.report(ReportRoute(route: .crewDetail(scheduleID: scheduleID, isCancelRecord: isCancelRecord))))
    )
  }

  private static func notice(_ id: String, _ title: String, _ scheduleID: Int) -> SampleCatalogEntry {
    SampleCatalogEntry(
      id: "notice.\(id)",
      title: title,
      destination: .route(.report(ReportRoute(route: .crewNoticeList(scheduleID: scheduleID))))
    )
  }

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

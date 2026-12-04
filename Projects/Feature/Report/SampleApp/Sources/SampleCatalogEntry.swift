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
    ),
    (
      "참가 신청, 결제 (B3~B6)",
      [
        joinDetail("apply", "B3 참가 신청 (유료, 상세에서 신청)", 102),
        joinDetail("applyFree", "B3 참가 신청 (무료, 바로 확정)", 105),
        joinDetail("applySeatFull", "B6 남은 자리가 없어요", SampleCrewJoinFixture.seatFullOnApplyID),
        joinDetail("applyNotRecruiting", "B6 모집 중이 아님", SampleCrewJoinFixture.notRecruitingOnApplyID),
        joinDetail("applyBlocked", "B6 차단된 크루", SampleCrewJoinFixture.blockedOnApplyID),
        joinDetail("applyDuplicated", "B6 이미 신청", SampleCrewJoinFixture.duplicatedOnApplyID),
        payment("normal", "B4 결제", SampleCrewJoinFixture.payNormalMatchID, 102),
        payment("allPoint", "B4-1 포인트로 전액 (전액 사용)", SampleCrewJoinFixture.payAllPointMatchID, 101),
        payment("expiredOnEntry", "B6 결제 시간이 지났어요 (들어올 때)", SampleCrewJoinFixture.payExpiredOnEntryMatchID, 101),
        payment("timeout", "B6 결제 시간이 지났어요 (남은 시간 0)", SampleCrewJoinFixture.payTimeoutMatchID, 101),
        payment("failed", "B6 결제를 실패했어요", SampleCrewJoinFixture.payFailedMatchID, 102),
        payment("cancelled", "B6 크루가 취소됐어요", SampleCrewJoinFixture.payCancelledMatchID, 102),
        payment("unsupported", "B4 결제 준비 중 (manual 아닌 PG)", SampleCrewJoinFixture.payUnsupportedMatchID, 102),
        payment("lost", "B4 승인 응답 유실 → 확정 확인", SampleCrewJoinFixture.payLostMatchID, 102),
        joinComplete("card", "B5 참가 확정 (카드, 포인트)", 102, SampleCrewJoinFixture.cardOrderID),
        joinComplete("point", "B5 참가 확정 (포인트로 전액)", 101, SampleCrewJoinFixture.pointOrderID),
        joinComplete("free", "B5 참가 확정 (무료 크루)", 105, nil)
      ]
    ),
    (
      "참가 취소 (C4-1, C4-2)",
      [
        cancelJoin("join", "C4-1 참가 취소 (50% 환불)", 1),
        cancelJoin("pointOnly", "C4-1 참가 취소 (포인트로 낸 참가)", SampleCrewCancelFixture.pointOnlyMatchID),
        cancelJoin("unable", "C4-2 취소할 수 없어요 (들어올 때)", SampleCrewCancelFixture.notCancellableMatchID),
        cancelJoin("closedWhileCancelling", "C4-2 취소할 수 없어요 (취소하는 사이 마감)", SampleCrewCancelFixture.closedWhileCancellingMatchID)
      ]
    ),
    (
      "내 크루 (C1, C2-1~C2-3)",
      [
        SampleCatalogEntry(id: "myCrew", title: "C2-1 내 크루 (진행 중)", destination: .route(.report(ReportRoute(route: .myCrew)))),
        SampleCatalogEntry(id: "myCrew.cancelled", title: "C2-3 내 크루 (취소/환불)", destination: .route(.report(ReportRoute(route: .myCrewCancelRecords))))
      ]
    )
  ]

  private static func cancelJoin(_ id: String, _ title: String, _ matchID: Int) -> SampleCatalogEntry {
    SampleCatalogEntry(
      id: "cancelJoin.\(id)",
      title: title,
      destination: .route(.report(ReportRoute(route: .crewCancelJoin(
        matchID: matchID,
        scheduleID: SampleCrewDetailFixture.confirmedID,
        showsMyCrewAfter: true
      ))))
    )
  }

  private static func joinDetail(_ id: String, _ title: String, _ scheduleID: Int) -> SampleCatalogEntry {
    SampleCatalogEntry(
      id: "join.\(id)",
      title: title,
      destination: .route(.report(ReportRoute(route: .crewDetail(scheduleID: scheduleID))))
    )
  }

  private static func payment(_ id: String, _ title: String, _ matchID: Int, _ scheduleID: Int) -> SampleCatalogEntry {
    SampleCatalogEntry(
      id: "pay.\(id)",
      title: title,
      destination: .route(.report(ReportRoute(route: .crewPayment(matchID: matchID, scheduleID: scheduleID))))
    )
  }

  private static func joinComplete(_ id: String, _ title: String, _ scheduleID: Int, _ orderID: Int?) -> SampleCatalogEntry {
    SampleCatalogEntry(
      id: "complete.\(id)",
      title: title,
      destination: .route(.report(ReportRoute(route: .crewJoinComplete(scheduleID: scheduleID, orderID: orderID))))
    )
  }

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

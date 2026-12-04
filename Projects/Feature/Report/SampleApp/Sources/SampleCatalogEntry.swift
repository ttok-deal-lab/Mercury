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
      "댓글 (B1-3, B1-4, B1-5, E6-7)",
      [
        SampleCatalogEntry(
          id: "comment.list",
          title: "B1-3 댓글 전체 (⋯ 신고, 차단, 내 댓글 수정, 삭제)",
          destination: .route(.report(ReportRoute(route: .crewComments(scheduleID: 102, focusesInput: false))))
        ),
        SampleCatalogEntry(
          id: "comment.leader",
          title: "E6-7 댓글 (크루장, 답글 달기)",
          destination: .route(.report(ReportRoute(route: .crewComments(scheduleID: SampleCrewDetailFixture.myCrewID, focusesInput: false))))
        ),
        SampleCatalogEntry(
          id: "comment.blocked",
          title: "B1-3 크루장이 차단 (입력 막힘)",
          destination: .route(.report(ReportRoute(route: .crewComments(scheduleID: SampleCrewDetailFixture.blockedID, focusesInput: false))))
        ),
        SampleCatalogEntry(
          id: "comment.empty",
          title: "B1-3 댓글 없음",
          destination: .route(.report(ReportRoute(route: .crewComments(scheduleID: 105, focusesInput: true))))
        )
      ]
    ),
    (
      "크루장 프로필 (B2, B2-1, B2-2)",
      [
        SampleCatalogEntry(
          id: "leaderProfile.recruiting",
          title: "B2 크루장 프로필 (모집중)",
          destination: .route(.report(ReportRoute(route: .crewLeaderProfile(leaderUserID: SampleCrewFixture.bongcheonKing.crewLeaderUserId))))
        ),
        SampleCatalogEntry(
          id: "leaderProfile.reviews",
          title: "B2-2 리뷰 (남의 프로필, 답글 달기 없음)",
          destination: .route(.report(ReportRoute(route: .crewLeaderProfile(leaderUserID: SampleCrewFixture.bongcheonKing.crewLeaderUserId, opensReviews: true))))
        ),
        SampleCatalogEntry(
          id: "leaderProfile.mine",
          title: "B2-2 리뷰 (내 프로필, 답글 달기)",
          destination: .route(.report(ReportRoute(route: .crewLeaderProfile(leaderUserID: SampleSignInInformation.myUserID, opensReviews: true))))
        ),
        SampleCatalogEntry(
          id: "leaderProfile.new",
          title: "B2 신규 크루장 (리뷰 없음, SNS 없음)",
          destination: .route(.report(ReportRoute(route: .crewLeaderProfile(leaderUserID: SampleCrewFixture.noryangjinNewbie.crewLeaderUserId))))
        )
      ]
    ),
    (
      "임장 리뷰 (C9, C9-1)",
      [
        SampleCatalogEntry(
          id: "review.detailWrite",
          title: "상세 하단 '리뷰 작성' (임장 완료, 보고서 제출)",
          destination: .route(.report(ReportRoute(route: .crewDetail(scheduleID: SampleCrewCompletedFixture.reviewWriteID))))
        ),
        SampleCatalogEntry(
          id: "review.write",
          title: "C9 임장 리뷰 작성",
          destination: .route(.report(ReportRoute(route: .crewReviewWrite(
            scheduleID: SampleCrewCompletedFixture.reviewWriteID,
            matchID: SampleCrewCompletedFixture.reviewWriteID
          ))))
        ),
        SampleCatalogEntry(
          id: "review.detailEdit",
          title: "상세 하단 '리뷰 수정'",
          destination: .route(.report(ReportRoute(route: .crewDetail(scheduleID: SampleCrewCompletedFixture.reviewEditID))))
        ),
        SampleCatalogEntry(
          id: "review.edit",
          title: "C9-1 임장 리뷰 수정 (쓴 값으로 채움)",
          destination: .route(.report(ReportRoute(route: .crewReviewEdit(scheduleID: SampleCrewCompletedFixture.reviewEditID, reviewID: 8_412))))
        ),
        SampleCatalogEntry(
          id: "review.hidden",
          title: "C9-1 신고로 숨겨진 리뷰 (수정 불가 안내)",
          destination: .route(.report(ReportRoute(route: .crewReviewEdit(scheduleID: SampleCrewCompletedFixture.reviewHiddenID, reviewID: 8_413))))
        )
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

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
        SampleCatalogEntry(id: "tab", title: "A1 임장크루 탭", destination: .root(.reportTab(isNeitherLeaderNorMember: false))),
        SampleCatalogEntry(
          id: "tab.noRole",
          title: "A1 임장크루 탭 (크루장도 크루원도 아님, 신청 배너)",
          destination: .root(.reportTab(isNeitherLeaderNorMember: true))
        ),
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
    ),
    (
      "보고서 섹션, 크루원 보고서 제출 (C5, C5-1, B1-8, C6)",
      [
        SampleCatalogEntry(id: "report.before", title: "C5 임장 완료, 보고서 내기 전", destination: .route(.report(ReportRoute(route: .crewDetail(scheduleID: SampleCrewReportSectionFixture.beforeSubmitID))))),
        SampleCatalogEntry(id: "report.after", title: "C5-1 보고서 낸 뒤", destination: .route(.report(ReportRoute(route: .crewDetail(scheduleID: SampleCrewReportSectionFixture.afterSubmitID))))),
        SampleCatalogEntry(id: "report.guest", title: "B1-8 임장 완료, 참가하지 않음", destination: .route(.report(ReportRoute(route: .crewDetail(scheduleID: SampleCrewReportSectionFixture.guestID))))),
        SampleCatalogEntry(id: "report.submit", title: "C6 보고서 제출", destination: .route(.report(ReportRoute(route: .crewReportSubmit(scheduleID: SampleCrewReportSectionFixture.beforeSubmitID))))),
        SampleCatalogEntry(id: "report.submitExists", title: "C6 이미 낸 대상", destination: .route(.report(ReportRoute(route: .crewReportSubmit(scheduleID: SampleCrewReportSectionFixture.submitExistsID))))),
        SampleCatalogEntry(id: "report.submitNotPDF", title: "C6 PDF 아님", destination: .route(.report(ReportRoute(route: .crewReportSubmit(scheduleID: SampleCrewReportSectionFixture.submitNotPDFID))))),
        SampleCatalogEntry(id: "report.submitTarget", title: "C6 대상 오류", destination: .route(.report(ReportRoute(route: .crewReportSubmit(scheduleID: SampleCrewReportSectionFixture.submitTargetInvalidID)))))
      ]
    ),
    (
      "모집 관리 (E6)",
      [
        manage("e6.recruiting", "E6-1 모집중 (결제 대기, 공지 1)", .crewManage(scheduleID: SampleCrewManageFixture.recruitingID)),
        manage("e6.success", "E6-2 성사, 임장 D-day (임장 완료 처리)", .crewManage(scheduleID: SampleCrewManageFixture.successID)),
        manage("e6.cancelled", "E6-8 크루장 취소 (전액 환불)", .crewManage(scheduleID: SampleCrewManageFixture.cancelledID)),
        manage("e6.failed", "E6-8 미성사", .crewManage(scheduleID: SampleCrewManageFixture.failedID)),
        manage("e6.upcoming", "E6-1 모집예정 (글 수정 전체 항목)", .crewManage(scheduleID: SampleCrewManageFixture.upcomingID)),
        manage("e6.locked", "E6-3 임장 내일 (수정 잠금 팝업)", .crewManage(scheduleID: SampleCrewManageFixture.lockedID)),
        manage("e6.members", "E6-5 크루원 전체", .crewManageMembers(scheduleID: SampleCrewManageFixture.recruitingID)),
        manage("e6.notice", "E6-4 크루장 공지 작성", .crewNoticeWrite(scheduleID: SampleCrewManageFixture.recruitingID)),
        manage("e6.edit", "E6-6 모집 글 수정 (모집 중)", .crewPostEdit(scheduleID: SampleCrewManageFixture.recruitingID)),
        manage("e6.editUpcoming", "E6-6 모집 글 수정 (모집예정, 전체 항목. 제목에 '겹침' 이면 409)", .crewPostEdit(scheduleID: SampleCrewManageFixture.upcomingID)),
        manage("e6.editLocked", "E6-6 모집 글 수정 (임장 내일: 저장하면 잠금 팝업)", .crewPostEdit(scheduleID: SampleCrewManageFixture.lockedID)),
        manage("e6.noticeList", "C3-1 크루장이 보는 공지 전체 (크루장 공지만 ⋯ 수정, 삭제)", .crewNoticeList(scheduleID: SampleCrewManageFixture.successID))
      ]
    ),
    ("크루장 · 크루원 보고서 (C7, C8, C8-1, C8-3)", crewReportEntries)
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

  private static func manage(_ id: String, _ title: String, _ route: ReportRoute.Route) -> SampleCatalogEntry {
    SampleCatalogEntry(id: id, title: title, destination: .route(.report(ReportRoute(route: route))))
  }
}

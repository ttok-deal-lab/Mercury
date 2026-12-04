//
//  SampleCatalogEntry+CrewReport.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Router

/// 크루장, 크루원 보고서 화면 (US-016). 내 크루의 보고서 탭(C2-5, C2-6)은 'myCrew' 에서 탭을 눌러 본다 (member 샘플).
extension SampleCatalogEntry {
  static let crewReportEntries: [SampleCatalogEntry] = [
    leaderReport("c7", "C7 크루장 보고서 (크루원 할인가)", SampleCrewReportFixture.memberPriceID),
    leaderReport("c7-1", "C7-1 크루장 보고서 (정가)", SampleCrewReportFixture.listPriceID),
    leaderReport("c7-2", "C7-2 내가 올린 보고서 (판매 현황)", SampleCrewReportFixture.uploaderID),
    leaderReport("c8", "C8 구매 후 (열기 · 다운로드 · 좋아요)", SampleCrewReportFixture.purchasedID),
    SampleCatalogEntry(
      id: "report.c8-1",
      title: "C8-1 미리보기 뷰어 (앞 3쪽 · 구매 버튼)",
      destination: .route(.report(ReportRoute(route: .crewReportViewer(scheduleID: 98, reportID: SampleCrewReportFixture.memberPriceID, isPreview: true))))
    ),
    SampleCatalogEntry(
      id: "report.viewer",
      title: "산 보고서 전체 뷰어",
      destination: .route(.report(ReportRoute(route: .crewReportViewer(scheduleID: 98, reportID: SampleCrewReportFixture.purchasedID, isPreview: false))))
    ),
    // 상세 보고서 섹션(C5-1) 샘플의 '흑석러버' 크루원만 공개 보고서. 작성자, 대상은 그 크루의 보고서 탭에서 찾는다.
    SampleCatalogEntry(
      id: "report.c8-3",
      title: "C8-3 크루원 보고서 보기",
      destination: .route(.report(ReportRoute(route: .crewMemberReport(scheduleID: SampleCrewReportSectionFixture.afterSubmitID, reportID: 2))))
    ),
    SampleCatalogEntry(
      id: "report.locked",
      title: "C8-3 볼 수 없는 보고서 (REPORT_LOCKED)",
      destination: .route(.report(ReportRoute(route: .crewMemberReport(scheduleID: 98, reportID: SampleCrewReportFixture.lockedMemberReportID))))
    ),
    SampleCatalogEntry(
      id: "report.pay",
      title: "보고서 결제 (결제 전 주문 301 · B4 재사용)",
      destination: .route(.report(ReportRoute(route: .crewReportPayment(scheduleID: 103, reportID: 82, orderID: 301))))
    )
  ]

  private static func leaderReport(_ id: String, _ title: String, _ reportID: Int) -> SampleCatalogEntry {
    SampleCatalogEntry(
      id: "report.\(id)",
      title: title,
      destination: .route(.report(ReportRoute(route: .crewLeaderReport(scheduleID: 98, reportID: reportID))))
    )
  }
}

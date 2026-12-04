//
//  SampleCrewReportFixture.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 크루장, 크루원 보고서 샘플 (C7, C7-1, C7-2, C8, C8-1, C8-3, C2-5, C2-6). 구매, 좋아요 상태는 SampleCrewReportStore 가 바꾼다.
/// 크루장 보고서: 81 구매 완료(C8), 77 구매 완료(정가), 82 결제 전 주문만 있음, 91 크루원 할인가(C7), 92 정가(C7-1),
/// 93 내가 올린 보고서(C7-2), 94 크루원 할인가(C2-6 둘째 카드), 901 방금 등록(E7 뒤 C7-2, 판매 0)
/// 크루원 보고서: 501 내가 올린 보고서(C2-5, C8-3), 512 볼 수 없는 보고서(REPORT_LOCKED)
enum SampleCrewReportFixture {
  static let purchasedID = 81
  static let memberPriceID = 91
  static let listPriceID = 92
  static let uploaderID = 93
  static let myMemberReportID = 501
  static let lockedMemberReportID = 512

  /// 처음부터 산 보고서 (구매 내역 C8-2 의 결제 완료 주문과 같다)
  static let initiallyPurchasedIDs: Set<Int> = [81, 77]

  /// 내 크루 > 크루장 보고서 (C2-6)
  static let joinedLeaderReportIDs = [81, 94]

  /// 내 크루 > 올린 보고서 (C2-5)
  static var myMemberReports: [CrewReport] {
    memberReports.filter { $0.userId == SampleSignInInformation.myUserID }
  }

  static func leaderReport(id: Int) -> CrewLeaderReport? {
    switch id {
    case 81: bongcheon(id: 81, scheduleID: 98, applicablePrice: 9_900)
    case 91: bongcheon(id: 91, scheduleID: 98, applicablePrice: 9_900)
    case 92: bongcheon(id: 92, scheduleID: 98, applicablePrice: 19_900)
    case 93:
      bongcheon(
        id: 93,
        scheduleID: 102,
        applicablePrice: 9_900,
        leaderUserID: SampleSignInInformation.myUserID,
        sales: CrewReportSales(salesAmount: 148_800, memberPriceCount: 9, listPriceCount: 3, expectedPayout: 133_920)
      )
    case 901:
      bongcheon(
        id: 901,
        scheduleID: 102,
        applicablePrice: 9_900,
        leaderUserID: SampleSignInInformation.myUserID,
        likeCount: 0,
        createdAt: Date(),
        sales: CrewReportSales(salesAmount: 0, memberPriceCount: 0, listPriceCount: 0, expectedPayout: 0)
      )
    case 94:
      report(
        id: 94, scheduleID: 99, scheduleTitle: "신림 소형 아파트와 빌라 임장", leaderUserID: 12, leaderName: "신림임장러",
        targetName: "관악 푸르지오 2단지", title: "신축 대비 시세와 입찰가 정리",
        previewText: "1. 신축 대비 시세 차이\n2. 빌라 밀집 지역 동선\n3. 입찰가 범위 정리",
        likeCount: 18, applicablePrice: 9_900, createdAt: SampleCrewDate.kst("2026-09-29 10:00"),
        fileName: "푸르지오2단지.pdf", fileSize: 3_250_000
      )
    case 77:
      report(
        id: 77, scheduleID: 98, scheduleTitle: "신림 소형 아파트와 빌라 임장", leaderUserID: 12, leaderName: "신림임장러",
        targetName: "신림 그린빌라", title: "재개발 구역 권리 관계 정리",
        previewText: "1. 재개발 구역 현황\n2. 권리 관계와 인수 사항\n3. 입찰 전 확인할 것",
        likeCount: 11, applicablePrice: 19_900, createdAt: SampleCrewDate.kst("2026-09-28 10:00"),
        fileName: "그린빌라권리분석.pdf", fileSize: 820_000
      )
    case 82:
      report(
        id: 82, scheduleID: 103, scheduleTitle: "상도동 신축 아파트 임장", leaderUserID: 14, leaderName: "상도동부엉이",
        targetName: "상도 래미안", title: "결제하지 않은 보고서",
        previewText: "1. 단지 개요\n2. 실거래가 흐름\n3. 입찰가 제안",
        likeCount: 4, applicablePrice: 19_900, createdAt: SampleCrewDate.kst("2026-10-20 10:00"),
        fileName: "상도래미안.pdf", fileSize: 2_100_000
      )
    default: nil
    }
  }

  static func memberReport(id: Int) -> CrewReport? {
    memberReports.first { $0.id == id }
  }

  // MARK: - private

  private static let memberReports: [CrewReport] = [
    CrewReport(
      id: 501,
      crewScheduleId: 99,
      crewLeaderUserId: 12,
      userId: SampleSignInInformation.myUserID,
      authorType: .crewMember,
      nickname: SampleSignInInformation.myNickname,
      propertyId: 4_101,
      targetName: "신림 그린빌라",
      title: "신림 그린빌라 임장 정리",
      previewText: nil,
      description: nil,
      likeCount: 3,
      fileName: "그린빌라임장.pdf",
      fileSize: 1_400_000,
      status: .uploaded,
      visibility: .crewOnly,
      createdAt: SampleCrewDate.kst("2026-09-30 18:00"),
      scheduleTitle: "신림 소형 아파트와 빌라 임장"
    ),
    CrewReport(
      id: 512,
      crewScheduleId: 98,
      crewLeaderUserId: 9,
      userId: 31,
      authorType: .crewMember,
      nickname: "흑석러버",
      propertyId: 4_102,
      targetName: "봉천 우성아파트",
      title: "봉천 우성아파트 현장 정리",
      previewText: nil,
      description: nil,
      likeCount: 7,
      fileName: "우성아파트.pdf",
      fileSize: 2_000_000,
      status: .uploaded,
      visibility: .crewOnly,
      createdAt: SampleCrewDate.kst("2026-10-14 20:00"),
      scheduleTitle: "봉천 두산과 우성 아파트 비교 임장"
    )
  ]

  /// 피그마 C7, C7-2, C8 의 봉천 두산아파트 보고서. 역할만 다르게 여러 ID 로 쓴다.
  private static func bongcheon(
    id: Int,
    scheduleID: Int,
    applicablePrice: Int,
    leaderUserID: Int = 9,
    likeCount: Int = 32,
    createdAt: Date = SampleCrewDate.kst("2026-10-13 09:00"),
    sales: CrewReportSales? = nil
  ) -> CrewLeaderReport {
    report(
      id: id, scheduleID: scheduleID, scheduleTitle: "봉천 두산과 우성 아파트 비교 임장", leaderUserID: leaderUserID,
      leaderName: leaderUserID == SampleSignInInformation.myUserID ? SampleSignInInformation.myNickname : "봉천임장왕",
      targetName: "봉천 두산아파트 104동", title: "실거래가 3년 비교와 적정 입찰가",
      previewText: "1. 실거래가 3년 비교\n- 두산 104동과 주변 단지\n2. 상권과 학군 현장 체크\n3. 적정 입찰가 제안 (최저가 대비)",
      likeCount: likeCount, applicablePrice: applicablePrice, createdAt: createdAt,
      fileName: "두산104동.pdf", fileSize: 4_404_019, sales: sales
    )
  }

  private static func report(
    id: Int,
    scheduleID: Int,
    scheduleTitle: String,
    leaderUserID: Int,
    leaderName: String,
    targetName: String,
    title: String,
    previewText: String,
    likeCount: Int,
    applicablePrice: Int,
    createdAt: Date,
    fileName: String,
    fileSize: Int,
    sales: CrewReportSales? = nil
  ) -> CrewLeaderReport {
    CrewLeaderReport(
      id: id,
      crewScheduleId: scheduleID,
      scheduleTitle: scheduleTitle,
      crewLeaderUserId: leaderUserID,
      leaderName: leaderName,
      propertyId: 3_001,
      targetName: targetName,
      title: title,
      previewText: previewText,
      likeCount: likeCount,
      price: 19_900,
      memberPrice: 9_900,
      applicablePrice: applicablePrice,
      isPurchased: false,
      isLiked: false,
      createdAt: createdAt,
      pageCount: 12,
      previewPageCount: 3,
      fileName: fileName,
      fileSize: fileSize,
      sales: sales
    )
  }
}

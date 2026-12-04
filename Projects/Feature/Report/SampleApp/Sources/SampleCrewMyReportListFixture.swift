//
//  SampleCrewMyReportListFixture.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 내 크루 '올린 보고서'(C2-5)와 '크루장 보고서'(C2-6) 탭의 샘플. 와이어프레임의 카드를 옮겼다.
enum SampleCrewMyReportListFixture {
  static var myMemberReports: [CrewReport] {
    [
      CrewReport(
        id: 95_801,
        crewScheduleId: 9552,
        crewLeaderUserId: SampleCrewFixture.sillimRunner.crewLeaderUserId,
        userId: 1,
        authorType: nil,
        nickname: "나",
        propertyId: 9_552_01,
        targetName: "신림 그린빌라",
        title: "신림 그린빌라 임장 정리",
        previewText: nil,
        description: nil,
        likeCount: 3,
        fileName: "그린빌라.pdf",
        fileSize: 1_802_400,
        status: nil,
        visibility: .crewOnly,
        createdAt: SampleCrewFixture.day(-66, hour: 21),
        scheduleTitle: "신림 소형 아파트와 빌라 임장"
      )
    ]
  }

  static var joinedLeaderReports: [CrewLeaderReport] {
    [
      leaderReport(
        id: 95_811,
        scheduleID: 9551,
        scheduleTitle: "봉천 두산과 우성 아파트 비교 임장",
        leader: SampleCrewFixture.bongcheonKing,
        targetName: "봉천 두산아파트 104동",
        title: "실거래가 3년 비교와 적정 입찰가",
        isPurchased: true,
        daysAgo: 53
      ),
      leaderReport(
        id: 95_812,
        scheduleID: 9552,
        scheduleTitle: "신림 소형 아파트와 빌라 임장",
        leader: SampleCrewFixture.sillimRunner,
        targetName: "관악 푸르지오 2단지",
        title: "신축 대비 시세와 입찰가 정리",
        isPurchased: false,
        daysAgo: 67
      )
    ]
  }

  // MARK: - private method

  private static func leaderReport(
    id: Int,
    scheduleID: Int,
    scheduleTitle: String,
    leader: CrewLeaderSummary,
    targetName: String,
    title: String,
    isPurchased: Bool,
    daysAgo: Int
  ) -> CrewLeaderReport {
    CrewLeaderReport(
      id: id,
      crewScheduleId: scheduleID,
      scheduleTitle: scheduleTitle,
      crewLeaderUserId: leader.crewLeaderUserId,
      leaderName: leader.leaderName,
      propertyId: nil,
      targetName: targetName,
      title: title,
      previewText: nil,
      likeCount: 12,
      price: 19_900,
      memberPrice: 9_900,
      // 참가한 크루의 크루장 보고서라 크루원 할인가가 적용된다.
      applicablePrice: 9_900,
      isPurchased: isPurchased,
      isLiked: false,
      createdAt: SampleCrewFixture.day(-daysAgo, hour: 20),
      pageCount: 12,
      previewPageCount: 3,
      fileName: "\(title).pdf",
      fileSize: 3_204_100,
      sales: nil
    )
  }
}

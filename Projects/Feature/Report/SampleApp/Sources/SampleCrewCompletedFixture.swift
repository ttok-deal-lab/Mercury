//
//  SampleCrewCompletedFixture.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 임장이 끝난 크루 샘플. 크루장 프로필의 완료된 임장 탭(B2-1)과 그 카드로 여는 크루 상세,
/// 참가한 크루원이 보는 상세의 '리뷰 작성' / '리뷰 수정' (C9, C9-1)이 쓴다.
enum SampleCrewCompletedFixture {
  static let doosanID = 7401
  static let snuStationID = 7402
  /// 참가해 보고서를 낸 크루원: 리뷰를 아직 안 씀 → 쓰면 '리뷰 수정'
  static let reviewWriteID = 7411
  /// 리뷰를 쓴 크루원 (C9-1 신림 소형 아파트와 빌라 임장)
  static let reviewEditID = 7412
  /// 쓴 리뷰가 신고로 숨겨진 크루원
  static let reviewHiddenID = 7413
  /// 참가 ID 는 크루 ID 와 같게 둔다.
  static let reviewedMatchID = reviewEditID
  static let hiddenReviewMatchID = reviewHiddenID

  /// 크루 상세 조회. 여기 없는 크루면 nil
  static func schedule(id: Int) -> CrewSchedule? {
    switch id {
    case doosanID: doosan()
    case snuStationID: snuStation()
    case reviewWriteID, reviewHiddenID: doosan(id: id, viewer: member(scheduleID: id))
    case reviewEditID: sillim()
    default: nil
    }
  }

  /// 크루장 프로필 완료된 임장 탭 (최근순). 봉천임장왕만 있다.
  static func leaderSchedules(leaderUserID: Int) -> [CrewSchedule] {
    guard leaderUserID == SampleCrewFixture.bongcheonKing.crewLeaderUserId else { return [] }
    return [doosan(), snuStation()]
  }

  // MARK: - private method

  private static let guest = SampleCrewDetailFixture.viewer(role: .guest)
  private static let leaderIntro = "관악구, 동작구에서 7년째 실거주와 투자를 함께 하고 있는 봉천임장왕입니다. 매달 2회 경매 물건을 같이 보고 시세와 상권을 정리해 드려요."

  /// 와이어프레임 B2-1, B1-8: 봉천 두산과 우성 아파트 비교 임장 (10.11, 7명 참여)
  static func doosan(id: Int = doosanID, viewer: CrewScheduleViewer = guest) -> CrewSchedule {
    completed(
      id: id,
      title: "봉천 두산과 우성 아파트 비교 임장",
      start: "2026-10-11 10:00",
      end: "2026-10-11 12:00",
      recruitStart: "2026-09-24 00:00",
      recruitEnd: "2026-10-08 00:00",
      capacity: 8,
      participants: 7,
      cost: 20_000,
      targetNote: "봉천역 3번 출구 주변 골목 상권",
      properties: [
        SampleCrewDetailFixture.property(1021, order: 1, name: "봉천 두산아파트 104동", price: 496_000_000, saleInDays: 11, failBidCount: 1, zzimCount: 110),
        SampleCrewDetailFixture.property(1023, order: 2, name: "봉천 우성아파트", price: 384_000_000, saleInDays: 24, failBidCount: 1, zzimCount: 54)
      ],
      leader: SampleCrewFixture.bongcheonKing,
      viewer: viewer
    )
  }

  /// 와이어프레임 C9-1: 신림 소형 아파트와 빌라 임장 (신림임장러, 09.27)
  private static func sillim() -> CrewSchedule {
    completed(
      id: reviewEditID,
      title: "신림 소형 아파트와 빌라 임장",
      district: "신림동",
      start: "2026-09-27 10:00",
      end: "2026-09-27 12:00",
      recruitStart: "2026-09-10 00:00",
      recruitEnd: "2026-09-24 00:00",
      capacity: 6,
      participants: 5,
      cost: 15_000,
      targetNote: nil,
      properties: [
        SampleCrewDetailFixture.property(1041, order: 1, name: "신림 현대아파트", price: 312_000_000, saleInDays: 10, failBidCount: 1, zzimCount: 38, address: "서울 관악구 신림동"),
        SampleCrewDetailFixture.property(1042, order: 2, name: "신림동 다세대 빌라", price: 168_000_000, saleInDays: 18, failBidCount: 2, zzimCount: 19, category: .villa, address: "서울 관악구 신림동")
      ],
      leader: SampleCrewFixture.sillimRunner,
      viewer: member(scheduleID: reviewEditID)
    )
  }

  /// 참가 확정 뒤 임장을 마치고 보고서를 낸 크루원. 리뷰를 썼는지는 리뷰 샘플을 따른다.
  private static func member(scheduleID: Int) -> CrewScheduleViewer {
    let review = SampleCrewReviewUsecase.shared.myReview(matchID: scheduleID)
    return CrewScheduleViewer(
      role: .member,
      match: CrewViewerMatch(matchId: scheduleID, status: .completed, participantCount: 1, paymentDueAt: nil, cancelReasonCode: nil),
      isOpenAlarmed: false,
      myReports: [CrewMyReport(id: scheduleID * 10, propertyId: nil, targetName: nil, visibility: .crewOnly)],
      isReviewWritten: review != nil,
      reviewId: review?.id,
      isBlockedByLeader: false
    )
  }

  /// 와이어프레임 B2-1: 서울대입구역 오피스텔 임장 (09.20, 6명 참여)
  private static func snuStation() -> CrewSchedule {
    completed(
      id: snuStationID,
      title: "서울대입구역 오피스텔 임장",
      start: "2026-09-20 14:00",
      end: "2026-09-20 16:00",
      recruitStart: "2026-09-03 00:00",
      recruitEnd: "2026-09-17 00:00",
      capacity: 6,
      participants: 6,
      cost: 15_000,
      targetNote: nil,
      properties: [
        SampleCrewDetailFixture.property(1031, order: 1, name: "서울대입구 센트럴 오피스텔", price: 215_000_000, saleInDays: 9, failBidCount: 2, zzimCount: 41, category: .office_tel),
        SampleCrewDetailFixture.property(1032, order: 2, name: "관악 하이츠 오피스텔", price: 188_000_000, saleInDays: 15, failBidCount: 1, zzimCount: 27, category: .office_tel)
      ],
      leader: SampleCrewFixture.bongcheonKing,
      viewer: guest
    )
  }

  static func completed(
    id: Int,
    title: String,
    district: String = "봉천동",
    start: String,
    end: String,
    recruitStart: String,
    recruitEnd: String,
    capacity: Int,
    participants: Int,
    cost: Int,
    targetNote: String?,
    properties: [CrewProperty],
    leader: CrewLeaderSummary,
    viewer: CrewScheduleViewer
  ) -> CrewSchedule {
    CrewSchedule(
      id: id,
      crewLeaderUserId: leader.crewLeaderUserId,
      title: title,
      description: "관악구 \(district) 경매 물건 \(properties.count)곳을 함께 둘러봐요. 매각기일이 가까운 순서로 방문하고, 단지별 시세와 주변 상권을 현장에서 같이 확인해요.",
      status: .completed,
      province: "서울특별시",
      city: "관악구",
      district: district,
      meetingStartAt: SampleCrewDate.kst(start),
      meetingEndAt: SampleCrewDate.kst(end),
      maxParticipants: capacity,
      currentParticipants: participants,
      requiredParticipants: (capacity + 1) / 2,
      cost: cost,
      recruitStartAt: SampleCrewDate.kst(recruitStart),
      recruitEndAt: SampleCrewDate.kst(recruitEnd),
      analysisTopics: [.commercial, .price, .school],
      targetNote: targetNote,
      propertyIds: properties.map(\.id),
      propertyCount: properties.count,
      properties: properties,
      leader: leader,
      leaderIntro: leader.crewLeaderUserId == SampleCrewFixture.bongcheonKing.crewLeaderUserId ? leaderIntro : "\(leader.leaderName)입니다. 현장에서 꼭 봐야 할 것들을 같이 짚어 드려요.",
      meetingPlace: nil,
      operationNotice: nil,
      viewer: viewer,
      completedAt: SampleCrewDate.kst(end)
    )
  }
}

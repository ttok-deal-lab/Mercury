//
//  SampleCrewDetailFixture.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 크루 상세(B1, B1-2)의 상태별 샘플. 와이어프레임의 내용을 그대로 옮겼다.
enum SampleCrewDetailFixture {
  static let seatFullID = 9003
  static let pendingPaymentID = 9004
  static let confirmedID = 9005
  static let paymentExpiredID = 9007
  static let blockedID = 9008
  static let myCrewID = 9010

  private static let guest = viewer(role: .guest)

  static func viewer(
    role: CrewViewerRoleType,
    match: CrewViewerMatch? = nil,
    isOpenAlarmed: Bool = false,
    isBlockedByLeader: Bool = false
  ) -> CrewScheduleViewer {
    CrewScheduleViewer(
      role: role,
      match: match,
      isOpenAlarmed: isOpenAlarmed,
      myReports: [],
      isReviewWritten: false,
      reviewId: nil,
      isBlockedByLeader: isBlockedByLeader
    )
  }

  static func match(
    _ status: CrewMatchStatusType,
    paymentDueAt: Date? = nil,
    cancelReasonCode: CrewMatchCancelReasonCodeType? = nil
  ) -> CrewViewerMatch {
    CrewViewerMatch(matchId: 1, status: status, participantCount: 1, paymentDueAt: paymentDueAt, cancelReasonCode: cancelReasonCode)
  }

  static func property(
    _ id: Int,
    order: Int,
    name: String,
    price: Int,
    saleInDays: Int,
    failBidCount: Int,
    zzimCount: Int,
    category: AuctionSalesCategory = .apartment,
    address: String = "서울 관악구 봉천동"
  ) -> CrewProperty {
    CrewProperty(
      id: id,
      visitOrder: order,
      buildingName: name,
      address: address,
      categories: [category],
      salesDate: SampleCrewFixture.day(saleInDays, hour: 10),
      appraisalPrice: price,
      pictureURL: nil,
      failBidCount: failBidCount,
      zzimCount: zzimCount,
      isVerified: false,
      isSoldOut: false
    )
  }

  static let bongcheonProperties = [
    property(1021, order: 1, name: "봉천 두산아파트 104동", price: 496_000_000, saleInDays: 11, failBidCount: 1, zzimCount: 110),
    property(1022, order: 2, name: "관악 푸르지오 2단지", price: 750_000_000, saleInDays: 16, failBidCount: 0, zzimCount: 86),
    property(1023, order: 3, name: "봉천 우성아파트", price: 384_000_000, saleInDays: 24, failBidCount: 1, zzimCount: 54)
  ]

  private static let bongcheonDescription = "관악구 봉천동 아파트 경매 물건 3곳을 함께 둘러봐요. 매각기일이 가까운 순서로 방문하고, 단지별 시세와 주변 상권을 현장에서 같이 확인해요."
  private static let bongcheonLeaderIntro = "관악구, 동작구에서 7년째 실거주와 투자를 함께 하고 있는 봉천임장왕입니다. 매달 2회 경매 물건을 같이 보고 시세와 상권을 정리해 드려요."
  private static let bongcheonTargetNote = "신림동 재개발 구역 일대 골목 상권, 봉천역 역세권 신축 빌라 2곳"

  /// 목록 샘플에 상세에서만 오는 값(소개, 대상 물건 카드, 보는 사람 상태)을 더한다.
  static func detail(
    _ base: CrewSchedule,
    id: Int? = nil,
    current: Int? = nil,
    pending: Int = 0,
    description: String? = nil,
    analysisTopics: [CrewAnalysisTopicType] = [.commercial, .price],
    targetNote: String? = nil,
    properties: [CrewProperty]? = nil,
    leaderIntro: String? = nil,
    meetingPlace: String? = nil,
    operationNotice: String? = nil,
    viewer: CrewScheduleViewer = guest
  ) -> CrewSchedule {
    let properties = properties ?? base.propertyIds.enumerated().map { index, propertyID in
      property(
        propertyID,
        order: index + 1,
        name: "\(base.district) 물건 \(index + 1)",
        price: 320_000_000 + index * 85_000_000,
        saleInDays: 9 + index * 6,
        failBidCount: index % 2,
        zzimCount: 40 + index * 13,
        address: "서울 \(base.city) \(base.district)"
      )
    }
    let current = current ?? base.currentParticipants
    return CrewSchedule(
      id: id ?? base.id,
      crewLeaderUserId: base.crewLeaderUserId,
      title: base.title,
      description: description ?? "\(base.city) \(base.district) 일대를 함께 둘러보고 현장에서 시세와 주변 환경을 같이 확인해요.",
      status: base.status,
      province: base.province,
      city: base.city,
      district: base.district,
      meetingStartAt: base.meetingStartAt,
      meetingEndAt: base.meetingEndAt,
      maxParticipants: base.maxParticipants,
      currentParticipants: current,
      pendingParticipants: pending,
      requiredParticipants: base.requiredParticipants,
      remainingSeats: max(base.maxParticipants - current - pending, 0),
      cost: base.cost,
      recruitStartAt: base.recruitStartAt,
      recruitEndAt: base.recruitEndAt,
      analysisTopics: analysisTopics,
      targetNote: targetNote ?? base.targetNote,
      propertyIds: properties.map(\.id),
      propertyCount: properties.count,
      properties: properties,
      leader: base.leader,
      leaderIntro: leaderIntro ?? base.leader.map { "\($0.leaderName)입니다. 현장에서 꼭 봐야 할 것들을 같이 짚어 드려요." },
      meetingPlace: meetingPlace,
      operationNotice: operationNotice,
      viewer: viewer
    )
  }

  private static func base(_ id: Int) -> CrewSchedule {
    guard let schedule = SampleCrewFixture.publicSchedules.first(where: { $0.id == id }) else {
      preconditionFailure("샘플 크루 \(id) 가 없습니다.")
    }
    return schedule
  }

  private static func bongcheon(
    id: Int? = nil,
    current: Int? = nil,
    meetingPlace: String? = nil,
    operationNotice: String? = nil,
    viewer: CrewScheduleViewer = guest
  ) -> CrewSchedule {
    detail(
      base(102),
      id: id,
      current: current,
      description: bongcheonDescription,
      analysisTopics: [.commercial, .price, .school],
      targetNote: bongcheonTargetNote,
      properties: bongcheonProperties,
      leaderIntro: bongcheonLeaderIntro,
      meetingPlace: meetingPlace,
      operationNotice: operationNotice,
      viewer: viewer
    )
  }

  /// 상태별 상세. 여기 없는 크루는 목록 샘플에 기본 내용을 더해 돌려준다.
  static func schedule(id: Int) -> CrewSchedule? {
    switch id {
    case 102:
      // B1 모집중, 미참가
      return bongcheon()
    case seatFullID:
      // 정원 마감
      return detail(base(103), id: seatFullID, current: 10)
    case pendingPaymentID:
      // 결제 대기: 자리 하나가 내 신청으로 잡혀 있다.
      return detail(
        base(101),
        id: pendingPaymentID,
        pending: 1,
        viewer: viewer(role: .member, match: match(.pendingPayment, paymentDueAt: Date().addingTimeInterval(29 * 60 + 41)))
      )
    case confirmedID:
      // 참가 확정 (아직 모집 중)
      return bongcheon(
        id: confirmedID,
        current: 5,
        meetingPlace: "봉천역 4번 출구 앞",
        operationNotice: "편한 신발과 물을 챙겨 오세요.",
        viewer: viewer(role: .member, match: match(.confirmed))
      )
    case paymentExpiredID:
      // 결제 만료: 다시 신청할 수 있다.
      return detail(
        base(101),
        id: paymentExpiredID,
        viewer: viewer(role: .member, match: match(.cancelledBySystem, cancelReasonCode: .paymentExpired))
      )
    case blockedID:
      // 참가 불가: 크루장이 나를 차단
      return bongcheon(id: blockedID, viewer: viewer(role: .guest, isBlockedByLeader: true))
    case myCrewID:
      // 크루장이 자기 크루를 볼 때
      return bongcheon(
        id: myCrewID,
        meetingPlace: "봉천역 4번 출구 앞",
        operationNotice: "편한 신발과 물을 챙겨 오세요.",
        viewer: viewer(role: .leader)
      )
    default:
      return SampleCrewFixture.publicSchedules.first { $0.id == id }.map { detail($0) }
    }
  }
}

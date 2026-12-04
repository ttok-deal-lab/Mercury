//
//  SampleCrewReportSectionFixture.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 임장 완료 크루 상세의 보고서 섹션(C5, C5-1, B1-8)과 크루원 보고서 제출(C6)의 샘플.
/// 와이어프레임 '봉천 두산과 우성 아파트 비교 임장' 을 옮겼다.
enum SampleCrewReportSectionFixture {
  /// C5 임장 완료, 크루원, 보고서 내기 전
  static let beforeSubmitID = 9571
  /// C5-1 임장 완료, 크루원, 보고서 낸 뒤
  static let afterSubmitID = 9572
  /// B1-8 임장 완료, 참가하지 않음
  static let guestID = 9573
  /// C6 제출: 이미 낸 대상 (REPORT_ALREADY_EXISTS)
  static let submitExistsID = 9574
  /// C6 제출: PDF 아님 (FILE_NOT_PDF)
  static let submitNotPDFID = 9575
  /// C6 제출: 고를 수 없는 대상 (REPORT_TARGET_INVALID)
  static let submitTargetInvalidID = 9576
  /// 내 크루 완료 카드 '봉천 두산과 우성 아파트 비교 임장' (SampleCrewMyCrewFixture). 크루장 보고서 한 건
  static let myCrewCompletedID = 9551

  private static let myReportID = 95_721

  static func schedule(id: Int) -> CrewSchedule? {
    switch id {
    case beforeSubmitID, submitExistsID, submitNotPDFID, submitTargetInvalidID, myCrewCompletedID:
      return completedSchedule(id: id, viewer: memberViewer(id: id, myReports: []))
    case afterSubmitID:
      return completedSchedule(id: id, viewer: memberViewer(id: id, myReports: [myReport]))
    case guestID:
      return completedSchedule(id: id, viewer: SampleCrewDetailFixture.viewer(role: .guest))
    default:
      return nil
    }
  }

  /// 보고서 섹션 응답. 낸 뒤에는 크루원만 공개 보고서도 열리고 내 보고서가 목록에 들어 있다.
  static func reportTab(scheduleID: Int) -> CrewReportTab? {
    switch scheduleID {
    case beforeSubmitID, submitExistsID, submitNotPDFID, submitTargetInvalidID, myCrewCompletedID:
      return CrewReportTab(
        leaderReports: [leaderReport(scheduleID: scheduleID, isMember: true)],
        memberReports: [memberReport(1, scheduleID: scheduleID, nickname: "신림러", targetIndex: 0, visibility: .public)],
        lockedMemberReportCount: 2,
        myReports: []
      )
    case afterSubmitID:
      return CrewReportTab(
        leaderReports: [leaderReport(scheduleID: scheduleID, isMember: true)],
        memberReports: [
          memberReport(myReportID, scheduleID: scheduleID, nickname: "나", targetIndex: 0, visibility: .crewOnly, title: "봉천 두산아파트 104동 임장 정리"),
          memberReport(1, scheduleID: scheduleID, nickname: "신림러", targetIndex: 0, visibility: .public),
          memberReport(2, scheduleID: scheduleID, nickname: "흑석러버", targetIndex: 1, visibility: .crewOnly),
          memberReport(3, scheduleID: scheduleID, nickname: "관악새내기", targetIndex: 0, visibility: .crewOnly)
        ],
        lockedMemberReportCount: 0,
        myReports: [myReport]
      )
    case guestID:
      return CrewReportTab(
        leaderReports: [leaderReport(scheduleID: scheduleID, isMember: false)],
        memberReports: [memberReport(1, scheduleID: scheduleID, nickname: "신림러", targetIndex: 0, visibility: .public)],
        lockedMemberReportCount: 2,
        myReports: []
      )
    default:
      return nil
    }
  }

  /// 제출 결과. 오류 샘플 크루는 서버처럼 오류 코드로 거절한다.
  static func upload(_ request: CrewMemberReportUploadRequest) throws -> CrewReport {
    switch request.scheduleId {
    case submitExistsID:
      throw CrewServerError(code: .reportAlreadyExists, statusCode: 409)
    case submitNotPDFID:
      throw CrewServerError(code: .fileNotPDF, statusCode: 400)
    case submitTargetInvalidID:
      throw CrewServerError(code: .reportTargetInvalid, statusCode: 400)
    default:
      return CrewReport(
        id: myReportID,
        crewScheduleId: request.scheduleId,
        crewLeaderUserId: SampleCrewFixture.bongcheonKing.crewLeaderUserId,
        userId: 1,
        authorType: nil,
        nickname: "나",
        propertyId: request.propertyId,
        targetName: nil,
        title: request.title,
        previewText: nil,
        description: nil,
        likeCount: 0,
        fileName: request.file.fileName,
        fileSize: request.file.data.count,
        status: nil,
        visibility: request.visibility,
        createdAt: Date(),
        scheduleTitle: nil
      )
    }
  }

  // MARK: - private method

  private static var properties: [CrewProperty] {
    Array(SampleCrewDetailFixture.bongcheonProperties.prefix(2))
  }

  private static var myReport: CrewMyReport {
    CrewMyReport(id: myReportID, propertyId: properties[0].id, targetName: properties[0].buildingName, visibility: .crewOnly)
  }

  private static func memberViewer(id: Int, myReports: [CrewMyReport]) -> CrewScheduleViewer {
    CrewScheduleViewer(
      role: .member,
      match: CrewViewerMatch(matchId: id, status: .completed, participantCount: 1, paymentDueAt: nil, cancelReasonCode: nil),
      isOpenAlarmed: false,
      myReports: myReports,
      isReviewWritten: false,
      reviewId: nil,
      isBlockedByLeader: false
    )
  }

  private static func completedSchedule(id: Int, viewer: CrewScheduleViewer) -> CrewSchedule {
    let base = SampleCrewFixture.schedule(
      id: id,
      title: "봉천 두산과 우성 아파트 비교 임장",
      status: .completed,
      city: "관악구",
      district: "봉천동",
      meetingInDays: -55,
      endHour: 12,
      capacity: 8,
      current: 7,
      cost: 20_000,
      recruitStartInDays: -72,
      deadlineInDays: -59,
      propertyCount: 2,
      targetNote: "봉천역 3번 출구 주변 골목 상권",
      leader: SampleCrewFixture.bongcheonKing
    )
    let isMember = viewer.role == .member
    return SampleCrewDetailFixture.detail(
      base,
      description: "관악구 봉천동 아파트 경매 물건 2곳을 함께 둘러봐요. 매각기일이 가까운 순서로 방문하고, 단지별 시세와 주변 상권을 현장에서 같이 확인해요.",
      analysisTopics: [.commercial, .price, .school],
      properties: properties,
      meetingPlace: isMember ? "봉천역 2번 출구 앞" : nil,
      operationNotice: isMember ? "편한 신발, 보조배터리" : nil,
      viewer: viewer
    )
  }

  private static func leaderReport(scheduleID: Int, isMember: Bool) -> CrewLeaderReport {
    CrewLeaderReport(
      id: scheduleID * 10 + 1,
      crewScheduleId: scheduleID,
      scheduleTitle: "봉천 두산과 우성 아파트 비교 임장",
      crewLeaderUserId: SampleCrewFixture.bongcheonKing.crewLeaderUserId,
      leaderName: SampleCrewFixture.bongcheonKing.leaderName,
      propertyId: properties[0].id,
      targetName: properties[0].buildingName,
      title: "실거래가 3년 비교와 적정 입찰가",
      previewText: "실거래가, 상권, 학군 현장 체크",
      likeCount: 32,
      price: 19_900,
      memberPrice: 9_900,
      // 참가한 크루원에게만 크루원 할인가가 적용된다.
      applicablePrice: isMember ? 9_900 : 19_900,
      isPurchased: false,
      isLiked: false,
      createdAt: Date(),
      pageCount: 12,
      previewPageCount: 3,
      fileName: "두산104동.pdf",
      fileSize: 4_404_019,
      sales: nil
    )
  }

  private static func memberReport(
    _ id: Int,
    scheduleID: Int,
    nickname: String,
    targetIndex: Int,
    visibility: CrewReportVisibilityType,
    title: String = "현장 정리"
  ) -> CrewReport {
    let property = properties[targetIndex]
    return CrewReport(
      id: id,
      crewScheduleId: scheduleID,
      crewLeaderUserId: SampleCrewFixture.bongcheonKing.crewLeaderUserId,
      userId: 100 + id,
      authorType: nil,
      nickname: nickname,
      propertyId: property.id,
      targetName: property.buildingName,
      title: title,
      previewText: nil,
      description: nil,
      likeCount: 0,
      fileName: nil,
      fileSize: nil,
      status: nil,
      visibility: visibility,
      createdAt: Date(),
      scheduleTitle: nil
    )
  }
}

//
//  SampleCrewFixture.swift
//  ReportSampleApp
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

import Domain

/// 와이어프레임 v10 의 샘플 내용을 그대로 옮긴 크루 데이터. 날짜는 오늘 기준으로 만들어 D-n 이 항상 같게 나온다.
enum SampleCrewFixture {
  private static let calendar: Calendar = {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = TimeZone(identifier: "Asia/Seoul") ?? .current
    return calendar
  }()

  /// 오늘 0시에서 days 일 뒤의 hour 시
  static func day(_ days: Int, hour: Int = 0) -> Date {
    let start = calendar.startOfDay(for: Date())
    return calendar.date(byAdding: DateComponents(day: days, hour: hour), to: start) ?? start
  }

  /// '마감 D-n' 이 되도록 n 일 뒤 24:00 (서버 저장값은 그 다음 날 0시)
  static func deadline(_ days: Int) -> Date {
    day(days + 1)
  }

  static func leader(_ id: Int, _ name: String, rating: Double, reviewCount: Int, crewCount: Int = 3) -> CrewLeaderSummary {
    CrewLeaderSummary(
      crewLeaderUserId: id,
      leaderName: name,
      profileImageURL: nil,
      averageRating: rating,
      reviewCount: reviewCount,
      crewCount: crewCount
    )
  }

  static let bongcheonKing = leader(9, "봉천임장왕", rating: 4.8, reviewCount: 12, crewCount: 8)
  static let isuDetective = leader(21, "이수동탐정", rating: 4.9, reviewCount: 20)
  static let sangdoOwl = leader(22, "상도동부엉이", rating: 4.7, reviewCount: 9)
  static let sillimRunner = leader(23, "신림임장러", rating: 4.6, reviewCount: 7)
  static let heukseokLover = leader(24, "흑석러버", rating: 4.5, reviewCount: 4)
  static let noryangjinNewbie = leader(25, "노량진새내기", rating: 0, reviewCount: 0, crewCount: 1)

  static func schedule(
    id: Int,
    title: String,
    status: CrewScheduleStatusType = .recruiting,
    city: String,
    district: String,
    meetingInDays: Int,
    startHour: Int = 10,
    endHour: Int = 13,
    capacity: Int,
    current: Int,
    pending: Int = 0,
    cost: Int,
    recruitStartInDays: Int = -7,
    deadlineInDays: Int,
    propertyCount: Int,
    targetNote: String? = nil,
    leader: CrewLeaderSummary
  ) -> CrewSchedule {
    CrewSchedule(
      id: id,
      crewLeaderUserId: leader.crewLeaderUserId,
      title: title,
      description: nil,
      status: status,
      province: "서울특별시",
      city: city,
      district: district,
      meetingStartAt: day(meetingInDays, hour: startHour),
      meetingEndAt: day(meetingInDays, hour: endHour),
      maxParticipants: capacity,
      currentParticipants: current,
      pendingParticipants: pending,
      requiredParticipants: (capacity + 1) / 2,
      cost: cost,
      recruitStartAt: day(recruitStartInDays),
      recruitEndAt: deadline(deadlineInDays),
      targetNote: targetNote,
      propertyIds: Array(1...max(propertyCount, 1)).prefix(propertyCount).map { id * 10 + $0 },
      leader: leader,
      meetingPlace: nil,
      operationNotice: nil
    )
  }

  /// 목록에 보이는 크루 (모집 중, 모집예정, 성사)
  static let publicSchedules: [CrewSchedule] = [
    schedule(id: 101, title: "사당역 주변 오피스텔 투어", city: "동작구", district: "사당동", meetingInDays: 10, startHour: 19, endHour: 21, capacity: 6, current: 4, cost: 15_000, deadlineInDays: 2, propertyCount: 2, leader: isuDetective),
    schedule(id: 102, title: "봉천동 아파트 3곳 같이 임장해요", city: "관악구", district: "봉천동", meetingInDays: 6, capacity: 10, current: 4, cost: 30_000, deadlineInDays: 3, propertyCount: 3, leader: bongcheonKing),
    schedule(id: 103, title: "상도 래미안 시세 비교 임장", city: "동작구", district: "상도동", meetingInDays: 12, capacity: 10, current: 8, cost: 20_000, deadlineInDays: 4, propertyCount: 2, leader: sangdoOwl),
    schedule(id: 104, title: "신림 재개발 구역 빌라 임장 (초보 환영)", city: "관악구", district: "신림동", meetingInDays: 13, startHour: 14, endHour: 16, capacity: 8, current: 2, cost: 20_000, deadlineInDays: 5, propertyCount: 4, leader: sillimRunner),
    schedule(id: 105, title: "노량진 빌라 첫 임장 같이 가요", city: "동작구", district: "노량진동", meetingInDays: 13, capacity: 6, current: 2, cost: 0, deadlineInDays: 6, propertyCount: 2, leader: noryangjinNewbie),
    schedule(id: 107, title: "신림동 골목 상권 답사", city: "관악구", district: "신림동", meetingInDays: 14, capacity: 6, current: 1, cost: 10_000, deadlineInDays: 7, propertyCount: 0, targetNote: "신림동 재개발 구역 일대 골목 상권", leader: sillimRunner),
    schedule(id: 106, title: "봉천동 빌라 경매 기초 임장", city: "관악구", district: "봉천동", meetingInDays: 20, capacity: 8, current: 3, cost: 20_000, deadlineInDays: 9, propertyCount: 3, leader: bongcheonKing),
    schedule(id: 201, title: "흑석 뉴타운 재개발 임장", status: .upcoming, city: "동작구", district: "흑석동", meetingInDays: 20, capacity: 10, current: 0, cost: 25_000, recruitStartInDays: 2, deadlineInDays: 12, propertyCount: 3, leader: heukseokLover),
    schedule(id: 202, title: "상도동 재개발 구역 임장", status: .upcoming, city: "동작구", district: "상도동", meetingInDays: 25, capacity: 6, current: 0, cost: 0, recruitStartInDays: 5, deadlineInDays: 15, propertyCount: 2, leader: sangdoOwl),
    schedule(id: 301, title: "봉천역 소형 아파트 퇴근길 임장", status: .closed, city: "관악구", district: "봉천동", meetingInDays: 2, startHour: 19, endHour: 21, capacity: 8, current: 6, cost: 10_000, deadlineInDays: -3, propertyCount: 2, leader: bongcheonKing)
  ]
}

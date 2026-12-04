//
//  ReportDebugMock.swift
//  Report
//
//  Created by 최수훈 on 11/2/26.
//

#if DEBUG
import Foundation

/// ReportDebugOptions 를 켰을 때 화면에 채우는 가짜 데이터
enum ReportDebugMock {
  private static let leaders: [(name: String, rating: Double?)] = [
    ("봉천임장왕", 4.8),
    ("이수동탐정", 4.9),
    ("흑석러버", 4.5),
    ("신림임장러", nil)
  ]

  /// 크루장 이름 · 평점을 채운다. 평점 nil 은 리뷰 0건(신규).
  static func withLeader(_ item: ReportCrewItem) -> ReportCrewItem {
    let leader = leaders[abs(item.id) % leaders.count]
    return item.replacingLeader(name: leader.name, rating: leader.rating)
  }

  static func upcomingItems(now: Date = Date(), calendar: Calendar = .current) -> [ReportCrewItem] {
    let meeting = calendar.date(byAdding: .day, value: 14, to: now)
    return [
      ReportCrewItem(
        id: -1,
        title: "흑석 뉴타운 재개발 임장",
        status: .upcoming,
        countdown: .open(days: 2),
        cost: 25_000,
        meetingStartAt: meeting,
        regionName: "동작구 흑석동",
        propertyCount: 3,
        currentCount: 0,
        capacity: 10,
        requiredCount: 5,
        leaderName: "흑석러버",
        leaderRating: 4.5
      ),
      ReportCrewItem(
        id: -2,
        title: "상도 래미안 시세 비교 임장",
        status: .upcoming,
        countdown: .open(days: 0),
        cost: 0,
        meetingStartAt: meeting,
        regionName: "동작구 상도동",
        propertyCount: 2,
        currentCount: 0,
        capacity: 6,
        requiredCount: 3,
        leaderName: "상도동부엉이",
        leaderRating: nil
      )
    ]
  }
}
#endif

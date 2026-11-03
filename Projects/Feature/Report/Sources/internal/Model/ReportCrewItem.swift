//
//  ReportCrewItem.swift
//  Report
//
//  Created by 최수훈 on 10/8/26.
//

import Foundation

struct ReportCrewItem: Identifiable {
  let id: Int
  let title: String
  let status: ReportCrewStatusType
  /// 모집예정은 오픈까지, 모집중은 마감까지, 성사는 임장일까지 남은 일수. 일시가 없으면 nil.
  let countdownDays: Int?
  /// 1인 참가비(원), 0 = 무료
  let cost: Int
  let meetingStartAt: Date?
  /// 예) 동작구 사당동
  let regionName: String
  let propertyCount: Int
  /// 확정 인원
  let currentCount: Int
  let capacity: Int
  /// 성사 최소 인원 ⌈정원 × 0.5⌉
  let requiredCount: Int
  /// 크루 응답에 크루장 정보가 아직 없어 서버가 내려주기 전까지 nil 이다 (#325).
  let leaderName: String?
  /// nil 이면 리뷰 0건(신규)
  let leaderRating: Double?

  var remainingCount: Int {
    max(capacity - currentCount, 0)
  }
  
  /// 성사까지 더 필요한 인원
  var remainingToSuccess: Int {
    max(requiredCount - currentCount, 0)
  }

  /// 마감 D-3 이하는 critical
  var isCountdownCritical: Bool {
    guard status == .recruiting, let countdownDays else { return false }
    return countdownDays <= 3
  }

  /// 남은 자리가 정원 20% 이하(최소 1)면 critical
  var isSeatCritical: Bool {
    guard capacity > 0 else { return false }
    return remainingCount <= max(1, capacity / 5)
  }

  /// 모집 막대 채움 비율 (확정 인원 / 정원)
  var filledRatio: Double {
    guard capacity > 0 else { return 0 }
    return min(Double(currentCount) / Double(capacity), 1)
  }

  func replacingLeader(name: String?, rating: Double?) -> ReportCrewItem {
    ReportCrewItem(
      id: id,
      title: title,
      status: status,
      countdownDays: countdownDays,
      cost: cost,
      meetingStartAt: meetingStartAt,
      regionName: regionName,
      propertyCount: propertyCount,
      currentCount: currentCount,
      capacity: capacity,
      requiredCount: requiredCount,
      leaderName: name,
      leaderRating: rating
    )
  }
}

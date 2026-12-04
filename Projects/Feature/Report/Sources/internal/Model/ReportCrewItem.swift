//
//  ReportCrewItem.swift
//  Report
//
//  Created by 최수훈 on 10/8/26.
//

import Foundation

/// 크루 카드에 그리는 값
struct ReportCrewItem: Identifiable {
  let id: Int
  let title: String
  let status: ReportCrewStatusType
  /// 모집예정은 오픈까지, 모집중은 마감까지, 성사는 임장일까지. 기준 일시가 없으면 nil.
  let countdown: CrewCountdownType?
  /// 1인 참가비(원), 0 = 무료
  let cost: Int
  let meetingStartAt: Date?
  /// 예) 동작구 사당동
  let regionName: String
  let propertyCount: Int
  /// 경매 물건 없이 글로만 대상을 적은 크루는 물건 수 자리에 '직접 입력' 을 보여준다.
  var hasTargetNote: Bool = false
  /// 확정 인원
  let currentCount: Int
  let capacity: Int
  /// 서버가 센 남은 자리 (정원 − 확정 − 결제 대기). 모르면 확정 인원으로만 계산한다.
  var remainingSeats: Int?
  /// 성사 최소 인원 ⌈정원 × 0.5⌉
  let requiredCount: Int
  var leaderName: String?
  /// nil 이면 리뷰 0건(신규)
  var leaderRating: Double?

  var remainingCount: Int {
    remainingSeats ?? max(capacity - currentCount, 0)
  }

  /// 성사까지 더 필요한 인원
  var remainingToSuccess: Int {
    max(requiredCount - currentCount, 0)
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
    var item = self
    item.leaderName = name
    item.leaderRating = rating
    return item
  }
}

//
//  CrewLeaderProfileRowType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 지금 탭에 보여줄 줄: 빈 목록 문구, 크루 카드(모집중, 완료된 임장), 리뷰
enum CrewLeaderProfileRowType: Identifiable {
  case empty(CrewLeaderProfileSectionType)
  case crew(CrewSchedule, section: CrewLeaderProfileSectionType)
  case review(CrewReview)

  var id: String {
    switch self {
    case .empty(let section): "\(section.rawValue)-empty"
    case .crew(let schedule, let section): "\(section.rawValue)-\(schedule.id)"
    case .review(let review): "review-\(review.id)"
    }
  }
}

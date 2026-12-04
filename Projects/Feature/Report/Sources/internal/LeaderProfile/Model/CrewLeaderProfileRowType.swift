//
//  CrewLeaderProfileRowType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 지금 탭에 보여줄 줄. 탭을 바꿀 때 목록을 한 ForEach 로 바꿔야 LazyVStack 이 빈 목록 문구까지 제대로 다시 그린다.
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

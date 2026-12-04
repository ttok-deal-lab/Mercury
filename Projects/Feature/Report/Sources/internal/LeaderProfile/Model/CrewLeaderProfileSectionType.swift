//
//  CrewLeaderProfileSectionType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import UIComponent

/// 크루장 프로필 탭: 모집중(B2), 완료된 임장(B2-1), 리뷰(B2-2)
enum CrewLeaderProfileSectionType: String, CaseIterable, Identifiable, Hashable {
  case recruiting
  case completed
  case review

  var id: String { rawValue }

  var title: String {
    switch self {
    case .recruiting: L10n.reportCrewStatusRecruiting
    case .completed: L10n.crewLeaderPublicTabCompleted
    case .review: L10n.crewLeaderPublicReview
    }
  }

  var emptyText: String {
    switch self {
    case .recruiting: L10n.crewLeaderPublicEmptyRecruiting
    case .completed: L10n.crewLeaderPublicEmptyCompleted
    case .review: L10n.crewLeaderPublicEmptyReview
    }
  }
}

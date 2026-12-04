//
//  CrewReviewVisibilityType+Title.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain
import UIComponent

extension CrewReviewVisibilityType {
  /// 작성자가 고를 수 있는 공개 범위 (BLOCKED 는 신고 처리 값이라 고를 수 없다)
  static let selectableCases: [CrewReviewVisibilityType] = [.public, .private]

  var title: String {
    switch self {
    case .public: L10n.crewReviewFormVisibilityPublic
    case .private, .blocked: L10n.crewReviewFormVisibilityPrivate
    }
  }
}

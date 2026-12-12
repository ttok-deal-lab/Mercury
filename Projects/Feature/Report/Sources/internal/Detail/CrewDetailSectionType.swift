//
//  CrewDetailSectionType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import UIComponent

/// 상세의 탭. 화면을 바꾸지 않고 그 섹션으로 스크롤하는 앵커다.
enum CrewDetailSectionType: String, CaseIterable, Identifiable, Hashable {
  case intro
  case property
  case report
  case comment

  var id: String { rawValue }

  var title: String {
    switch self {
    case .intro: L10n.crewDetailTabIntro
    case .property: L10n.crewDetailTabProperty
    case .report: L10n.crewDetailTabReport
    case .comment: L10n.crewDetailTabComment
    }
  }
}

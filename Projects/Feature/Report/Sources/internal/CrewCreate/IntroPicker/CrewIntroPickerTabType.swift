//
//  CrewIntroPickerTabType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import UIComponent

/// 소개 불러오기 탭 (E5)
enum CrewIntroPickerTabType: CaseIterable {
  case template
  case previous

  var title: String {
    switch self {
    case .template: L10n.crewCreateIntroTabTemplate
    case .previous: L10n.crewCreateIntroTabPrevious
    }
  }
}

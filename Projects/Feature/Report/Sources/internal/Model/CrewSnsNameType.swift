//
//  CrewSnsNameType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import UIComponent

/// SNS 링크 이름. 크루장 프로필에 이 이름의 버튼으로 보인다 (서버 제한 1~10자).
enum CrewSnsNameType: CaseIterable, Hashable {
  case blog
  case youtube
  case instagram
  case cafe
  case etc

  var title: String {
    switch self {
    case .blog: L10n.crewLeaderApplySnsBlog
    case .youtube: L10n.crewLeaderApplySnsYoutube
    case .instagram: L10n.crewLeaderApplySnsInstagram
    case .cafe: L10n.crewLeaderApplySnsCafe
    case .etc: L10n.crewLeaderApplySnsEtc
    }
  }
}

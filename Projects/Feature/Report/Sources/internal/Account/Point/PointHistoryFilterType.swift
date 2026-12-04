//
//  PointHistoryFilterType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain
import UIComponent

/// 포인트 내역(D0-2) 종류 칩
enum PointHistoryFilterType: CaseIterable {
  case all
  case earn
  case use
  case expire

  var title: String {
    switch self {
    case .all: L10n.reportFilterAll
    case .earn: L10n.crewPointFilterEarn
    case .use: L10n.crewPointFilterUse
    case .expire: L10n.crewPointFilterExpire
    }
  }

  /// 조회에 보낼 종류. 적립으로 찾으면 서버가 돌려받은 포인트(RETURN)도 함께 준다.
  var entryType: CrewPointEntryType? {
    switch self {
    case .all: nil
    case .earn: .earn
    case .use: .use
    case .expire: .expire
    }
  }
}

//
//  ReportCrewSortType.swift
//  Report
//
//  Created by 최수훈 on 10/25/26.
//

import Foundation

import Domain
import UIComponent

enum ReportCrewSortType {
  /// 검색 결과 기본 정렬
  case relevance
  case deadlineAsc
  case deadlineDesc
  case feeAsc
  case feeDesc
  case remainingDesc
  case remainingAsc

  /// 목록(검색 전) 정렬. 기본은 마감 임박순
  static let listOptions: [ReportCrewSortType] = [.deadlineAsc, .deadlineDesc, .feeAsc, .feeDesc, .remainingDesc, .remainingAsc]
  /// 검색 결과 정렬. 정확도순이 기본이고 나머지는 목록과 같다.
  static let searchOptions: [ReportCrewSortType] = [.relevance] + listOptions

  var title: String {
    switch self {
    case .relevance: L10n.crewSearchSortRelevance
    case .deadlineAsc: L10n.reportCrewListSortDeadlineAsc
    case .deadlineDesc: L10n.reportCrewListSortDeadlineDesc
    case .feeAsc: L10n.reportCrewListSortFeeAsc
    case .feeDesc: L10n.reportCrewListSortFeeDesc
    case .remainingDesc: L10n.reportCrewListSortRemainingDesc
    case .remainingAsc: L10n.reportCrewListSortRemainingAsc
    }
  }

  var serverOrder: CrewScheduleOrderType {
    switch self {
    case .relevance: .relevance
    case .deadlineAsc: .recruitEndAsc
    case .deadlineDesc: .recruitEndDesc
    case .feeAsc: .priceAsc
    case .feeDesc: .priceDesc
    case .remainingDesc: .remainingDesc
    case .remainingAsc: .remainingAsc
    }
  }
}

//
//  MyCrewChipType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain
import UIComponent

/// 내 크루 '참여한 크루' 탭의 칩
enum MyCrewChipType: CaseIterable, Hashable {
  /// 결제 대기, 참가 확정 (C2-1)
  case inProgress
  /// 완료된 임장 (C2-2)
  case completed
  /// 취소/환불 (C2-3)
  case cancelled

  var title: String {
    switch self {
    case .inProgress: L10n.crewMycrewChipInProgress
    case .completed: L10n.crewMycrewCompleted
    case .cancelled: L10n.crewMycrewChipCancelled
    }
  }

  var matchTab: CrewMatchTabType {
    switch self {
    case .inProgress: .inProgress
    case .completed: .completed
    case .cancelled: .cancelled
    }
  }

  var emptyText: String {
    switch self {
    case .inProgress: L10n.crewMycrewEmptyInProgress
    case .completed: L10n.crewMycrewEmptyCompleted
    case .cancelled: L10n.crewMycrewEmptyCancelled
    }
  }
}

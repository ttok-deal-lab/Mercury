//
//  CrewManageMemberFilterType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain
import UIComponent

/// 크루원 전체(E6-5) 칩. 수는 신청 인원의 합이다 (전체 7 / 참가 확정 5 / 결제 대기 1 / 취소 1).
enum CrewManageMemberFilterType: CaseIterable {
  case all
  case confirmed
  case pendingPayment
  case cancelled

  var title: String {
    switch self {
    case .all: L10n.reportFilterAll
    case .confirmed: L10n.crewStatusConfirmed
    case .pendingPayment: L10n.crewStatusPendingPayment
    case .cancelled: L10n.reportLeaderCenterFilterCancelled
    }
  }

  /// 서버 필터. 전체는 nil
  var filter: CrewLeaderMatchFilterType? {
    switch self {
    case .all: nil
    case .confirmed: .confirmed
    case .pendingPayment: .pendingPayment
    case .cancelled: .cancelled
    }
  }

  func count(in counts: CrewLeaderMatchCounts) -> Int {
    switch self {
    case .all: counts.total
    case .confirmed: counts.confirmed
    case .pendingPayment: counts.pendingPayment
    case .cancelled: counts.cancelled
    }
  }
}

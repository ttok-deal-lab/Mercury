//
//  ReportCrewLeaderBannerType.swift
//  Report
//
//  Created by 최수훈 on 10/18/26.
//

import Foundation

import Domain
import Router
import UIComponent

/// 상단 배너 상태. 크루장 상태 전이 기준으로 사용자가 직접 할 수 있는 행동만 버튼으로 노출한다.
/// 재신청(POST)은 거절·등록 취소에서만 가능하고, 휴면·정지 복귀는 운영팀만 할 수 있다.
enum ReportCrewLeaderBannerType: Equatable {
  case apply
  case pending
  case rejected(reason: String?)
  case leader
  case inactive(reason: String?)
  case suspended(reason: String?)
  
  init(status: CrewLeaderStatusType?, reason: String?) {
    let reason = reason?.trimmedOrNil
    switch status {
    case nil, .deleted: self = .apply
    case .pending: self = .pending
    case .rejected: self = .rejected(reason: reason)
    case .active: self = .leader
    case .inactive: self = .inactive(reason: reason)
    case .suspended: self = .suspended(reason: reason)
    }
  }
  
  var title: String {
    switch self {
    case .apply: L10n.reportLeaderApplyTitle
    case .pending: L10n.reportLeaderStatusPendingTitle
    case .rejected: L10n.reportLeaderStatusRejectedTitle
    case .leader: L10n.reportLeaderBannerTitle
    case .inactive: L10n.reportLeaderStatusInactiveTitle
    case .suspended: L10n.reportLeaderStatusSuspendedTitle
    }
  }
  
  /// 운영팀 사유가 있으면 안내 문구 대신 사유를 보여준다.
  var description: String {
    switch self {
    case .apply, .leader: L10n.reportLeaderApplyDesc
    case .pending: L10n.reportLeaderStatusPendingDesc
    case let .rejected(reason): reason ?? L10n.reportLeaderStatusRejectedDesc
    case let .inactive(reason): reason ?? L10n.reportLeaderStatusInactiveDesc
    case let .suspended(reason): reason ?? L10n.reportLeaderStatusSuspendedDesc
    }
  }
  
  var buttonTitle: String? {
    switch self {
    case .apply: L10n.reportLeaderApplyButton
    case .rejected: L10n.reportLeaderReapplyButton
    case .leader: L10n.reportLeaderBannerButton
    case .pending, .inactive, .suspended: nil
    }
  }
  
  var destination: ReportRoute.Route? {
    switch self {
    case .apply, .rejected: .crewLeaderApply
    case .leader: .createCrewRoom
    case .pending, .inactive, .suspended: nil
    }
  }
}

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

/// 임장크루 탭 위쪽의 크루장 배너 (D3). 서버 크루장 상태로 정한다.
/// 휴면, 정지는 계정 상태라 배너 없이 로그인할 때 팝업으로 안내한다 (C12).
enum ReportCrewLeaderBannerType: Equatable {
  /// 미신청, 등록 취소
  case apply
  /// 심사 중
  case pending
  case rejected(reason: String?)
  /// 승인 (첫 크루 전)
  case leader
  /// 휴면, 정지: 배너 없음
  case hidden
  
  init(status: CrewLeaderStatusType?, reason: String?) {
    let reason = reason?.trimmedOrNil
    switch status {
    case nil, .deleted: self = .apply
    case .pending: self = .pending
    case .rejected: self = .rejected(reason: reason)
    case .active: self = .leader
    case .inactive, .suspended: self = .hidden
    }
  }
  
  var isVisible: Bool {
    self != .hidden
  }
  
  var title: String {
    switch self {
    case .apply: L10n.reportLeaderApplyTitle
    case .pending: L10n.crewLeaderBannerPendingTitle
    case .rejected: L10n.crewLeaderBannerRejectedTitle
    case .leader: L10n.crewLeaderBannerLeaderTitle
    case .hidden: ""
    }
  }
  
  /// 반려는 운영팀 사유가 있으면 사유를 보여준다.
  var description: String {
    switch self {
    case .apply: L10n.crewLeaderBannerApplyDesc
    case .pending: L10n.crewLeaderBannerPendingDesc
    case let .rejected(reason): reason ?? L10n.reportLeaderStatusRejectedDesc
    case .leader: L10n.crewLeaderBannerLeaderDesc
    case .hidden: ""
    }
  }
  
  var buttonTitle: String? {
    switch self {
    case .apply: L10n.reportLeaderApplyButton
    case .pending: L10n.crewLeaderApplicationTitle
    case .rejected: L10n.crewLeaderBannerReapply
    case .leader: L10n.reportLeaderBannerButton
    case .hidden: nil
    }
  }
  
  /// 심사 중의 '신청 내용' 은 보조 버튼, 나머지는 주 버튼
  var isPrimaryButton: Bool {
    self != .pending
  }
  
  var destination: ReportRoute.Route? {
    switch self {
    case .apply: .crewLeaderApply
    case .pending: .crewLeaderApplication
    // 반려 뒤 다시 신청은 안내(D1)를 건너뛰고 신청 화면으로 바로 간다.
    case .rejected: .crewLeaderApplyDetail
    case .leader: .crewCreate(scheduleID: nil)
    case .hidden: nil
    }
  }
}

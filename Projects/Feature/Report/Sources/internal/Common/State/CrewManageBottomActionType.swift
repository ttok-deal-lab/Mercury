//
//  CrewManageBottomActionType.swift
//  Report
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

import UIComponent

/// 모집 관리 하단 버튼 (크루장)
enum CrewManageBottomActionType: Equatable, CaseIterable {
  case none
  case continueDraft
  case editPost
  case complete
  case registerReport

  var title: String? {
    switch self {
    case .none: nil
    case .continueDraft: L10n.crewActionContinueDraft
    case .editPost: L10n.crewActionEditPost
    case .complete: L10n.crewActionComplete
    case .registerReport: L10n.crewActionRegisterReport
    }
  }
}

extension CrewManageBottomActionType {
  init(status: ReportCrewStatusType) {
    switch status {
    case .draft: self = .continueDraft
    case .upcoming, .recruiting: self = .editPost
    case .success: self = .complete
    case .completed: self = .registerReport
    case .failed, .cancelled: self = .none
    }
  }
}

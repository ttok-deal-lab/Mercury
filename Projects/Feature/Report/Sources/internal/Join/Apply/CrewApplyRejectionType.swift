//
//  CrewApplyRejectionType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain
import UIComponent

/// 서버가 참가 신청을 거절한 이유 (B6 신청 예외). 안내 뒤 상세를 새로고침해 하단 버튼을 바꾼다.
enum CrewApplyRejectionType {
  /// 신청하는 사이 남은 자리가 없어짐
  case seatFull
  /// 모집예정이거나 모집이 끝남
  case notRecruiting
  /// 크루장이 나를 차단
  case blocked
  /// 이미 신청한 크루 (결제 대기, 참가 확정, 임장 완료)
  case duplicated

  init?(error: Error) {
    guard let serverError = error as? CrewServerError else { return nil }
    switch serverError.code {
    case .crewSeatFull: self = .seatFull
    case .crewNotRecruiting: self = .notRecruiting
    case .crewBlocked: self = .blocked
    default:
      // 이미 신청한 경우는 errorCode 없이 409 로만 온다.
      guard serverError.statusCode == 409 else { return nil }
      self = .duplicated
    }
  }

  var title: String {
    switch self {
    case .seatFull: L10n.crewApplyFailSeatFullTitle
    case .notRecruiting: L10n.crewApplyFailNotRecruitingTitle
    case .blocked: L10n.crewActionBlocked
    case .duplicated: L10n.crewApplyFailDuplicatedTitle
    }
  }

  var description: String {
    switch self {
    case .seatFull: L10n.crewApplyFailSeatFullDesc
    case .notRecruiting: L10n.crewApplyFailNotRecruitingDesc
    case .blocked: L10n.crewApplyFailBlockedDesc
    case .duplicated: L10n.crewApplyFailDuplicatedDesc
    }
  }
}

//
//  ReportCrewStatusType.swift
//  Report
//
//  Created by 최수훈 on 10/8/26.
//

import SwiftUI

import UIComponent

/// 크루 자체의 상태 (v10 상태 표의 크루장 7행). 목록 카드와 크루장 화면이 쓴다.
/// 보는 사람의 신청까지 반영한 상태는 CrewMemberDisplayStatusType 이다.
enum ReportCrewStatusType: CaseIterable {
  /// 크루장 본인에게만 보이는 작성 중 크루
  case draft
  /// 게시했지만 모집 기간 시작 전 (#320)
  case upcoming
  case recruiting
  /// 모집 마감 때 성사 기준을 채운 크루 (CLOSED)
  case success
  case completed
  /// 미성사, 전액 환불
  case failed
  case cancelled

  var title: String {
    switch self {
    case .draft: return L10n.crewStatusDraft
    case .upcoming: return L10n.reportCrewListUpcoming
    case .recruiting: return L10n.reportCrewStatusRecruiting
    case .success: return L10n.reportCrewStatusSuccess
    case .completed: return L10n.reportCrewStatusCompleted
    case .failed: return L10n.reportCrewStatusFailed
    case .cancelled: return L10n.reportCrewStatusCancelled
    }
  }

  var tone: CrewLabelToneType {
    switch self {
    case .recruiting, .success: .primary
    case .draft, .upcoming, .completed: .neutral
    case .failed, .cancelled: .critical
    }
  }
}

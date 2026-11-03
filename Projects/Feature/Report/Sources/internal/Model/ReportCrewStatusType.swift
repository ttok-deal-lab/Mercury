//
//  ReportCrewStatusType.swift
//  Report
//
//  Created by 최수훈 on 10/8/26.
//

import SwiftUI

import UIComponent

/// 라벨 색은 v3 상태 규칙: primary = 진행 중 · 참여 가능, neutral = 대기 · 종료, critical = 실패
enum ReportCrewStatusType {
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
    case .draft: return L10n.reportCrewStatusDraft
    case .upcoming: return L10n.reportCrewListUpcoming
    case .recruiting: return L10n.reportCrewStatusRecruiting
    case .success: return L10n.reportCrewStatusSuccess
    case .completed: return L10n.reportCrewStatusCompleted
    case .failed: return L10n.reportCrewStatusFailed
    case .cancelled: return L10n.reportCrewStatusCancelled
    }
  }

  var textColor: Color {
    switch self {
    case .recruiting, .success: return Asset.Colors.primary.color
    case .draft, .upcoming, .completed: return Asset.Colors.neutralSubtler.color
    case .failed, .cancelled: return Asset.Colors.critical.color
    }
  }

  var backgroundColor: Color {
    switch self {
    case .recruiting, .success: return Asset.Colors.primaryLight.color
    case .draft, .upcoming, .completed: return Asset.Colors.neutralWeak.color
    case .failed, .cancelled: return Asset.Colors.criticalWeak.color
    }
  }
}

//
//  CrewManageMemberItem+CrewMatch.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain
import UIComponent

extension CrewManageMemberItem {
  /// - Parameter showsDetail: false 면 인원만 (성사, 임장 완료 크루의 미리보기 E6-2)
  init(match: CrewMatch, showsDetail: Bool = true) {
    let content = Self.content(of: match)
    self.init(
      id: match.id,
      name: match.nickname ?? "",
      countText: CrewFormat.people(match.participantCount),
      detail: showsDetail ? content.detail : .none,
      badge: content.badge
    )
  }

  // MARK: - private method

  private static func content(of match: CrewMatch) -> (detail: CrewManageMemberDetailType, badge: CrewManageMemberBadgeType?) {
    switch match.status {
    case .pendingPayment:
      return (match.paymentDueAt.map(CrewManageMemberDetailType.paymentDue) ?? .none, .pendingPayment)
    case .confirmed, .completed, .none:
      return (match.paidAt.map { .text(L10n.crewManageMemberPaid(CrewFormat.shortDate($0))) } ?? .none, nil)
    case .cancelledByUser:
      return (cancelledText(match), .cancelledJoin)
    case .cancelledByLeader, .cancelledBySystem:
      if match.isCrewCancelRefund {
        return (refundText(match), match.refund?.refundedAt == nil ? nil : .refunded)
      }
      return (cancelledText(match), match.cancelReasonCode == .paymentExpired ? .paymentExpired : .cancelledJoin)
    }
  }

  /// 예) 10.16(금) 취소
  private static func cancelledText(_ match: CrewMatch) -> CrewManageMemberDetailType {
    match.cancelledAt.map { .text(L10n.crewManageMemberCancelled(CrewFormat.shortDate($0))) } ?? .none
  }

  /// 예) 15,000원 환불. 포인트도 돌려받았으면 29,000원과 1,000P 환불. 환불 내역이 아직 없으면 낸 참가비로 쓴다 (전액 환불).
  private static func refundText(_ match: CrewMatch) -> CrewManageMemberDetailType {
    let amount = match.refund?.amount ?? 0
    let point = match.refund?.returnPoint ?? 0
    let refund: String
    if point > 0 {
      refund = CrewFormat.refund(amount: amount, point: point)
    } else {
      refund = CrewFormat.won(amount > 0 ? amount : match.cost)
    }
    return .text(L10n.crewManageMemberRefund(refund))
  }
}

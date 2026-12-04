//
//  CrewManageMemberBadgeType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import UIComponent

/// 크루원 줄 오른쪽 작은 라벨 (E6-1, E6-5, E6-8)
enum CrewManageMemberBadgeType: Equatable {
  case pendingPayment
  /// 크루원이 참가를 취소함
  case cancelledJoin
  /// 30분 안에 결제하지 않아 신청이 취소됨
  case paymentExpired
  /// 크루 취소, 미성사로 전액 환불됨
  case refunded

  var title: String {
    switch self {
    case .pendingPayment: L10n.crewStatusPendingPayment
    case .cancelledJoin: L10n.crewActionCancelJoin
    case .paymentExpired: L10n.crewStatusPaymentExpired
    case .refunded: L10n.crewManageMemberRefunded
    }
  }

  var tone: CrewLabelToneType {
    self == .pendingPayment ? .critical : .neutral
  }
}

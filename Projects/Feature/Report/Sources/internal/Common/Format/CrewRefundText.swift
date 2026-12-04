//
//  CrewRefundText.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain
import UIComponent

/// 환불 문장 (내 크루 취소/환불 카드 C2-3, 취소된 크루 상세 C2-4).
/// 예) 10.10(토)에 7,500원(50%)이 환불됐어요. / 10.12(월)에 29,000원과 1,000P가 환불됐어요.
enum CrewRefundText {
  /// 돌려받은 것이 없으면 nil (결제 전 신청 취소, 결제 만료).
  /// - Parameter separator: 날짜와 금액 사이. 카드는 한 줄로 띄어 쓰고, 상세는 줄을 바꾼다.
  static func sentence(_ refund: CrewMatchRefund?, separator: String = " ") -> String? {
    guard let refund, let amountPart = amountPart(refund) else { return nil }
    guard let refundedAt = refund.refundedAt else { return amountPart }
    return L10n.crewRefundOnDate(CrewFormat.shortDate(refundedAt)) + separator + amountPart
  }

  // MARK: - private method

  /// 포인트를 함께 돌려받았으면 비율을 뺀다. 조사는 끝 글자를 따라 '원(50%)이', 'P가' 로 붙는다.
  private static func amountPart(_ refund: CrewMatchRefund) -> String? {
    switch (refund.amount > 0, refund.returnPoint > 0) {
    case (true, true):
      L10n.crewRefundPointDone(CrewFormat.refund(amount: refund.amount, point: refund.returnPoint))
    case (false, true):
      L10n.crewRefundPointDone(CrewFormat.point(refund.returnPoint))
    case (true, false):
      L10n.crewRefundAmountDone(CrewFormat.refund(amount: refund.amount, rate: refund.rate))
    case (false, false):
      nil
    }
  }
}

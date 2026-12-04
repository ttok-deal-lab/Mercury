//
//  CrewCancelConfirmText.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain
import UIComponent

/// 참가 취소 확인 팝업(C4-2)의 본문. 결제수단으로 돌려받는 금액만 알린다.
enum CrewCancelConfirmText {
  static func description(_ preview: CrewRefundPreview) -> String {
    if preview.refundAmount > 0 {
      // 예) 15,000원(50%)을 ↵ 결제수단으로 돌려드려요.
      return L10n.crewCancelConfirmDesc(CrewFormat.refund(amount: preview.refundAmount, rate: preview.refundRate))
    }
    // 포인트로만 냈으면 돌려받는 포인트를, 돌려받을 것이 없으면 그 사실을 알린다.
    if preview.returnPoint > 0 {
      return L10n.crewCancelConfirmPointDesc(CrewFormat.point(preview.returnPoint))
    }
    return L10n.crewCancelConfirmNoneDesc
  }
}

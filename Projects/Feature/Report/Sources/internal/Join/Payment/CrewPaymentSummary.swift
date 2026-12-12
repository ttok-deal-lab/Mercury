//
//  CrewPaymentSummary.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 결제 화면 위쪽에 보일 정보
struct CrewPaymentSummary: Equatable {
  /// 크루 제목 (보고서 구매는 보고서 제목)
  let title: String
  /// 예) 임장일 2026.10.25(일) 10:00
  let subtitle: String?
  /// 주문 금액(원). 포인트를 빼기 전
  let amount: Int
  /// 결제 기한. 참가비만 있다.
  let expiresAt: Date?
  let state: CrewPaymentEntryStateType
  /// 상품마다 다른 문구를 고른다. 참가비가 기본
  var productType: CrewPaymentProductType = .join
}

//
//  CrewPaymentProductType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import UIComponent

/// 결제하는 상품. 결제 화면(B4)의 문구 중 상품마다 다른 것(금액 줄 이름, 포인트 전액 안내와 버튼)을 가른다.
enum CrewPaymentProductType: Equatable {
  /// 크루 참가비
  case join
  /// 크루장 보고서. isMemberPrice: 크루원 할인가로 사는지
  case report(isMemberPrice: Bool)

  /// 금액 요약의 상품 금액 줄 이름
  var amountLabel: String {
    switch self {
    case .join: L10n.reportCrewListFee
    case .report(let isMemberPrice): isMemberPrice ? L10n.crewPurchasePriceMember : L10n.crewPurchasePriceList
    }
  }

  /// 포인트로 전액일 때 결제창 안내 대신 보이는 문구 (B4-1)
  var allPointGuide: String {
    switch self {
    case .join: L10n.crewPayAllPointGuide
    case .report: L10n.crewReportPayAllPointGuide
    }
  }

  /// 포인트로 전액일 때 결제 버튼
  var allPointButtonTitle: String {
    switch self {
    case .join: L10n.crewPayConfirmButton
    case .report: L10n.crewLeaderReportPurchase
    }
  }
}

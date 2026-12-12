//
//  ManualPaymentGateway.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 개발 서버의 manual 게이트웨이. 결제창 없이 바로 승인으로 넘어간다 (서버가 payToken 을 보지 않는다).
struct ManualPaymentGateway: PaymentGateway {
  func requestPayment(_ preparation: CrewPaymentPreparation) async -> PaymentGatewayResultType {
    .approved(payToken: nil)
  }
}

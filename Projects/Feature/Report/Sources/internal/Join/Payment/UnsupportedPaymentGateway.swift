//
//  UnsupportedPaymentGateway.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// 아직 연동하지 않은 PG. 결제창을 띄울 수 없어 '결제 준비 중' 안내로 끝난다.
struct UnsupportedPaymentGateway: PaymentGateway {
  func requestPayment(_ preparation: CrewPaymentPreparation) async -> PaymentGatewayResultType {
    .unsupported
  }
}

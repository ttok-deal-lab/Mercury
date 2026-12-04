//
//  PaymentGateway.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

/// PG 결제창. 결제 준비 결과를 받아 결제창을 띄우고, 승인에 쓸 키를 돌려준다.
/// PG 가 정해지면 그 SDK 를 감싼 구현을 더하고 CrewPaymentModelData 의 고르는 곳에 provider 를 잇는다.
protocol PaymentGateway {
  func requestPayment(_ preparation: CrewPaymentPreparation) async -> PaymentGatewayResultType
}

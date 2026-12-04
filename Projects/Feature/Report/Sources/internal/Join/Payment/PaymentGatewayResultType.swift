//
//  PaymentGatewayResultType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 결제창을 거친 결과
enum PaymentGatewayResultType: Equatable {
  /// 결제창이 승인에 쓸 키를 돌려줌. 결제창이 없는 게이트웨이는 nil
  case approved(payToken: String?)
  /// 사용자가 결제창을 닫음
  case cancelled
  /// 앱이 아직 붙이지 않은 PG
  case unsupported
}

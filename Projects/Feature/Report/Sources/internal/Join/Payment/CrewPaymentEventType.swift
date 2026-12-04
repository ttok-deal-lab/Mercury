//
//  CrewPaymentEventType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 결제 화면이 팝업이나 화면 이동으로 알려야 하는 일 (B6 결제 예외 포함)
enum CrewPaymentEventType: Equatable {
  case completed(orderID: Int?)
  /// 결제 시간이 지났어요
  case expired
  /// 크루가 취소됐어요
  case crewCancelled
  /// 결제를 실패했어요 (닫기, 다시 결제)
  case paymentFailed
  /// 포인트 금액이 맞지 않음
  case pointInvalid
  /// 앱이 아직 붙이지 않은 PG
  case unsupported
}

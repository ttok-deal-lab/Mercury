//
//  CrewPaymentEntryStateType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 결제 대상의 지금 상태. 결제 화면에 들어올 때와 승인 응답을 잃었을 때 본다.
enum CrewPaymentEntryStateType: Equatable {
  case payable
  /// 이미 결제됨. 무료이거나 주문을 모르면 nil
  case paid(orderID: Int?)
  /// 결제 시간이 지나 신청이 취소됨
  case expired
  /// 크루가 취소되어 신청도 취소됨
  case crewCancelled
  /// 그 밖의 이유로 결제할 수 없음 (내가 신청을 취소함 등)
  case unavailable
}

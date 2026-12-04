//
//  CrewPaymentMethod.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 결제수단. 포인트로 전액 결제하면 없다.
public struct CrewPaymentMethod: Sendable, Equatable {
  public let type: CrewPaymentMethodType?
  public let cardCompany: String?
  /// 마스킹된 카드 번호
  public let cardNumber: String?
  public let easyPayProvider: String?
  /// 서버가 만든 표시 문구. 예) 신한카드 1234
  public let label: String?

  public init(type: CrewPaymentMethodType?, cardCompany: String?, cardNumber: String?, easyPayProvider: String?, label: String?) {
    self.type = type
    self.cardCompany = cardCompany
    self.cardNumber = cardNumber
    self.easyPayProvider = easyPayProvider
    self.label = label
  }
}

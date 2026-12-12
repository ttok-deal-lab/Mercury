//
//  CrewPaymentMethodType.swift
//  Domain
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

public enum CrewPaymentMethodType: String, Sendable, CaseIterable {
  case card = "CARD"
  case easyPay = "EASY_PAY"
  case transfer = "TRANSFER"
  case mobile = "MOBILE"
  case etc = "ETC"
}

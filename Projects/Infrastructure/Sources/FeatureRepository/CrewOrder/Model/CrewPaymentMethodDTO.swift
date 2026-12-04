//
//  CrewPaymentMethodDTO.swift
//  Infrastructure
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain

struct CrewPaymentMethodDTO: Decodable {
  let type: String?
  let cardCompany: String?
  let cardNumber: String?
  let easyPayProvider: String?
  let label: String?

  func toCrewPaymentMethod() -> CrewPaymentMethod {
    CrewPaymentMethod(
      type: type.flatMap(CrewPaymentMethodType.init(rawValue:)),
      cardCompany: cardCompany?.nilIfEmpty,
      cardNumber: cardNumber?.nilIfEmpty,
      easyPayProvider: easyPayProvider?.nilIfEmpty,
      label: label?.nilIfEmpty
    )
  }
}

//
//  CrewPaymentAgreementType.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import AppFoundation
import UIComponent

/// 결제 전 필수 동의 4개. 모두 동의해야 결제 버튼이 켜진다.
enum CrewPaymentAgreementType: CaseIterable, Hashable {
  case terms
  case privacy
  case thirdParty
  case refund

  var title: String {
    switch self {
    case .terms: L10n.crewPayAgreeTerms
    case .privacy: L10n.crewPayAgreePrivacy
    case .thirdParty: L10n.crewPayAgreeThirdParty
    case .refund: L10n.crewPayAgreeRefund
    }
  }

  /// 전문 주소. 제3자 제공과 취소/환불 규정은 문서가 아직 없어 nil (전문 보기 화살표를 숨긴다).
  var documentURL: URL? {
    switch self {
    case .terms: URL(string: CommonURL.memberAgreement)
    case .privacy: URL(string: CommonURL.privacyPolicy)
    case .thirdParty, .refund: nil
    }
  }
}

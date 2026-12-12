//
//  CrewContentReportReasonType+Title.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain
import UIComponent

extension CrewContentReportReasonType {
  var title: String {
    switch self {
    case .spam: L10n.crewContentReportReasonSpam
    case .abuse: L10n.crewContentReportReasonAbuse
    case .privacy: L10n.crewContentReportReasonPrivacy
    case .illegal: L10n.crewContentReportReasonIllegal
    case .etc: L10n.crewContentReportReasonEtc
    }
  }
}

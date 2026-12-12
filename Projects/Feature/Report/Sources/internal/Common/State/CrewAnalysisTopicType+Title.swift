//
//  CrewAnalysisTopicType+Title.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

import Domain
import UIComponent

extension CrewAnalysisTopicType {
  /// 화면에 보이는 이름. 예) 상권분석
  var title: String {
    switch self {
    case .commercial: L10n.reportCrewCreateAnalysisCommercial
    case .infra: L10n.reportCrewCreateAnalysisInfra
    case .price: L10n.reportCrewCreateAnalysisPrice
    case .school: L10n.reportCrewCreateAnalysisSchool
    }
  }
}

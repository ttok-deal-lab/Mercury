//
//  CrewAnalysisTopicType.swift
//  Domain
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

/// 분석할 내용 (서버 `AnalysisTopic`)
public enum CrewAnalysisTopicType: String, Sendable, CaseIterable {
  /// 상권분석
  case commercial = "COMMERCIAL"
  /// 주변인프라
  case infra = "INFRA"
  /// 시세
  case price = "PRICE"
  /// 학군
  case school = "SCHOOL"
}

//
//  CrewMyReport.swift
//  Domain
//
//  Created by 최수훈 on 12/4/26.
//

import Foundation

/// 내가 낸 크루원 보고서 요약 (대상마다 하나)
public struct CrewMyReport: Sendable, Identifiable, Equatable {
  public let id: Int
  /// 대상 물건. nil 이면 그 밖의 임장 대상
  public let propertyId: Int?
  public let targetName: String?
  public let visibility: CrewReportVisibilityType
  
  public init(id: Int, propertyId: Int?, targetName: String?, visibility: CrewReportVisibilityType) {
    self.id = id
    self.propertyId = propertyId
    self.targetName = targetName
    self.visibility = visibility
  }
}

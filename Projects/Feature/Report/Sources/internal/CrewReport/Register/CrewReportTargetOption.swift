//
//  CrewReportTargetOption.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 보고서 대상 한 곳: 대상 물건, 또는 그 밖의 임장 대상(propertyID nil)
struct CrewReportTargetOption: Identifiable, Equatable {
  /// 그 밖의 임장 대상은 물건 id 가 없어 고정 값으로 구분한다.
  static let otherTargetID = -1

  let id: Int
  /// 서버에 보낼 대상 물건. nil 이면 그 밖의 임장 대상
  let propertyID: Int?
  let title: String
  /// 그 밖의 임장 대상의 글
  let note: String?
}

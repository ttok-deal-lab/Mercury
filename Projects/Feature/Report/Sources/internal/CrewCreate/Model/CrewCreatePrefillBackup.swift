//
//  CrewCreatePrefillBackup.swift
//  Report
//
//  Created by 최수훈 on 12/5/26.
//

import Foundation

/// 자동 입력 전 값. 되돌리기를 누르면 이 값으로 돌아간다.
struct CrewCreatePrefillBackup {
  let title: String
  let region: CrewCreateRegion?
  let scheduleDate: Date?
  let recruitEndDate: Date?
  let description: String
  let autoFields: Set<CrewCreateAutoFieldType>
}
